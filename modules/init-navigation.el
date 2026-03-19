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
              (files (project-files project))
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
        hel-leader-leader-keymap
        (define-keymap
          "f" #'my/leader-file-picker
          "e" #'my/leader-file-explorer
          "b" #'consult-buffer
          "s" #'save-buffer
          "/" #'consult-line
          "g" #'consult-ripgrep
          "p" #'project-switch-project
          "k" #'kill-current-buffer
          "S" #'consult-imenu
          "w" my/leader-window-map
          "q" #'save-buffers-kill-terminal))
  (which-key-add-keymap-based-replacements hel-leader-leader-keymap
    "f" "fuzzy files"
    "e" "file explorer"
    "b" "buffer picker"
    "s" "save file"
    "/" "line search"
    "g" "project grep"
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
