;;; init-navigation.el -*- lexical-binding: t; no-byte-compile: t; -*-

(use-package vertico
  :init
  (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package marginalia
  :init
  (marginalia-mode 1))

(use-package consult)

(use-package nerd-icons)

(use-package nerd-icons-dired
  :hook (dired-mode . nerd-icons-dired-mode))

(use-package dired
  :ensure nil
  :bind (:map dired-mode-map
              ("<backspace>" . dired-up-directory)
              ("DEL" . dired-up-directory)
              ("h" . dired-up-directory)
              ("l" . dired-find-file)
              ("RET" . dired-find-file)
              ("q" . quit-window)))

(use-package which-key
  :init
  (which-key-mode 1)
  :custom
  (which-key-idle-delay 0.3)
  (which-key-idle-secondary-delay 0.05)
  (which-key-max-description-length 36)
  (which-key-sort-order 'which-key-key-order-alpha)
  (which-key-show-operator-state-maps t))

(defun my/leader-pane-split-right ()
  "Create a pane to the right and focus it."
  (interactive)
  (select-window (split-window-right)))

(defun my/leader-pane-split-below ()
  "Create a pane below and focus it."
  (interactive)
  (select-window (split-window-below)))

(defvar my/leader-window-map
  (define-keymap
    "c" #'delete-window
    "o" #'other-window
    "q" #'delete-other-windows
    "s" #'my/leader-pane-split-below
    "v" #'my/leader-pane-split-right)
  "Leader keymap for pane operations.")

(defun my/leader-file-path (root candidate)
  "Resolve CANDIDATE under ROOT when needed."
  (if (file-name-absolute-p candidate)
      candidate
    (expand-file-name candidate root)))

(defun my/leader-file-picker ()
  "Fuzzy file picker for current project."
  (interactive)
  (let ((origin-window (selected-window)))
    (if-let* ((project (project-current nil))
              (root (project-root project))
              (files (mapcar (lambda (file)
                               (if (file-name-absolute-p file)
                                   (file-relative-name file root)
                                 file))
                             (project-files project)))
              (candidate (completing-read
                          (format "Find file (Project %s): "
                                  (file-name-nondirectory
                                   (directory-file-name root)))
                          files nil t)))
        (progn
          (select-window origin-window)
          (find-file (my/leader-file-path root candidate)))
      (let ((file (read-file-name "Find file: " default-directory nil t)))
        (select-window origin-window)
        (find-file file)))))

(defun my/leader-file-explorer ()
  "Open Dired in the current window."
  (interactive)
  (if-let ((project (project-current nil)))
      (dired (project-root project))
    (dired default-directory)))

(defun my/leader-open-terminal ()
  "Open an Eshell buffer in the current window."
  (interactive)
  (let ((default-directory
         (if-let ((project (project-current nil)))
             (project-root project)
           default-directory))
        (display-buffer-alist
          '(("\\*eshell\\*" (display-buffer-same-window)))))
    (eshell t)))

(defun my/hel-leader-handle-input-without-cx (orig key)
  "Treat c/x as regular leader keys instead of C-c/C-x prefixes."
  (if (and (null hel-leader--keys)
           (member key '("c" "x")))
      (progn
        (setq hel-leader--use-leader-map? t)
        (push key hel-leader--keys)
        (hel-leader--try-execute))
    (funcall orig key)))

(defun my/hel-leader-clean-preview (keymap)
  "Hide builtin prefix helpers from leader preview.
This keeps the preview limited to user-configured leader keys."
  (if (and (keymapp keymap)
           (null hel-leader--keys))
      (let ((clean (copy-keymap keymap)))
        (keymap-unset clean "c" t)
        (keymap-unset clean "x" t)
        (keymap-unset clean "m" t)
        (keymap-unset clean "g" t)
        clean)
    keymap))

(use-package magit
  :init
  (when (eq system-type 'windows-nt)
    (setq magit-git-executable
          (or (executable-find "git.exe")
              (executable-find "git")
              "git")))
  :commands (magit-status))

(use-package hel
  :ensure nil
  :after (which-key consult)
  :config
  (let ((hel-extensions-dir (expand-file-name "elpa/hel/extensions" user-emacs-directory)))
    (when (file-directory-p hel-extensions-dir)
      (add-to-list 'load-path hel-extensions-dir)))
  (require 'hel-leader)
  (setq hel-leader-echo t
        hel-leader-message-prefix "Leader: "
        hel-leader-meta-prefix nil
        hel-leader-ctrl-meta-prefix nil
        hel-leader-leader-keymap
        (define-keymap
          "TAB" #'next-buffer
          "<left>" #'windmove-left
          "<right>" #'windmove-right
          "<up>" #'windmove-up
          "<down>" #'windmove-down
          "f" #'my/leader-file-picker
          "e" #'my/leader-file-explorer
          "h" #'my/lsp-hover-doc
          "t" #'my/leader-open-terminal
          "m" #'magit-status
          "b" #'consult-buffer
          "s" #'save-buffer
          "/" #'consult-line
          "p" #'project-switch-project
          "k" #'kill-current-buffer
          "S" #'consult-imenu
          "w" my/leader-window-map
          "q" #'save-buffers-kill-terminal))
  (keymap-set hel-leader-leader-keymap "w c" #'delete-window)
  (keymap-set hel-leader-leader-keymap "w o" #'other-window)
  (keymap-set hel-leader-leader-keymap "w q" #'delete-other-windows)
  (keymap-set hel-leader-leader-keymap "w s" #'my/leader-pane-split-below)
  (keymap-set hel-leader-leader-keymap "w v" #'my/leader-pane-split-right)
  (advice-add 'hel-leader--handle-input-key :around #'my/hel-leader-handle-input-without-cx)
  (advice-add 'hel-leader--keymap-for-preview :filter-return #'my/hel-leader-clean-preview)
  (which-key-add-keymap-based-replacements hel-leader-leader-keymap
    "<tab>" "next buffer"
    "<left>" "window left"
    "<right>" "window right"
    "<up>" "window up"
    "<down>" "window down"
    "f" "fuzzy files"
    "e" "file explorer"
    "h" "hover docs"
    "t" "terminal"
    "m" "magit status"
    "b" "buffer picker"
    "s" "save file"
    "/" "line search"
    "p" "switch project"
    "k" "kill buffer"
    "S" "symbol picker"
    "w" "panes"
    "q" "quit emacs")
  (which-key-add-keymap-based-replacements my/leader-window-map
    "c" "close pane"
    "o" "other pane"
    "q" "only this pane"
    "s" "split below"
    "v" "split right"))

(provide 'init-navigation)
;;; init-navigation.el ends here
