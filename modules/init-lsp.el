;;; init-lsp.el -*- lexical-binding: t; no-byte-compile: t; -*-

(defun my/lsp-completion-setup ()
  "Use CAPE and Corfu with lsp-mode completions."
  (setf (alist-get 'styles (alist-get 'lsp-capf completion-category-defaults))
        '(orderless))
  (setq-local completion-at-point-functions
              (list (cape-capf-super
                     #'lsp-completion-at-point
                     #'cape-file
                     #'cape-dabbrev))))

(defun my/lsp-hover-doc ()
  "Show hover documentation on demand."
  (interactive)
  (if (fboundp 'lsp-ui-doc-glance)
      (lsp-ui-doc-glance)
    (lsp-describe-thing-at-point)))

(defun my/lsp-ignore-benign-server-errors (orig &rest args)
  "Suppress noisy rust-analyzer cancellation errors in the echo area."
  (let ((text (ignore-errors (apply #'format args))))
    (unless (and text
                 (or (string-match-p
                      "Error from the Language Server: content modified"
                      text)
                     (string-match-p
                      "Error from the Language Server: server cancelled the request"
                      text)))
      (apply orig args))))

(use-package corfu
  :init
  (global-corfu-mode 1)
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 1)
  (corfu-cycle t)
  (corfu-max-width 140)
  (corfu-preview-current nil)
  (corfu-quit-no-match 'separator)
  :config
  (corfu-popupinfo-mode 1))

(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-file))

(use-package copilot
  :hook (prog-mode . copilot-mode)
  :custom
  (copilot-idle-delay 0.2)
  (copilot-indent-offset-warning-disable t)
  :bind (:map copilot-completion-map
              ("<tab>" . copilot-accept-completion)
              ("TAB" . copilot-accept-completion)
              ("C-<right>" . copilot-accept-completion-by-word)
              ("<C-right>" . copilot-accept-completion-by-word)
              ("C-n" . copilot-next-completion)
              ("C-p" . copilot-previous-completion))
  :config
  (add-to-list 'copilot-indentation-alist '(prog-mode . tab-width))
  (defun my/copilot-ignore-cancel-log (orig level format &rest args)
    (let ((text (apply #'format format args)))
      (unless (and (eq level 'error)
                   (string-match-p "inlineCompletion failed: (:+code -32800" text))
        (apply orig level format args))))
  (advice-add 'copilot--log :around #'my/copilot-ignore-cancel-log))

(use-package yasnippet
  :init
  (yas-global-mode 1))

(use-package flycheck
  :init
  (global-flycheck-mode 1))

(use-package lsp-mode
  :commands (lsp lsp-deferred)
  :hook (lsp-completion-mode . my/lsp-completion-setup)
  :init
  (setq lsp-keymap-prefix "C-c l")
  :custom
  (lsp-completion-provider :none)
  (lsp-completion-show-detail nil)
  (lsp-completion-show-kind nil)
  (lsp-enable-snippet t)
  (lsp-enable-symbol-highlighting t)
  (lsp-idle-delay 0.5)
  (lsp-eldoc-enable-hover nil)
  (lsp-headerline-breadcrumb-enable t)
  (lsp-lens-enable t)
  (lsp-enable-on-type-formatting nil)
  (lsp-enable-indentation t)
  (lsp-enable-links t)
  (lsp-enable-file-watchers t)
  (lsp-enable-suggest-server-download nil)
  (lsp-diagnostic-provider :flycheck)
  (lsp-rust-analyzer-server-command '("rust-analyzer"))
  (lsp-rust-analyzer-cargo-watch-command "clippy")
  (lsp-rust-analyzer-proc-macro-enable t)
  (lsp-rust-analyzer-inlay-hints-enable t)
  (lsp-rust-analyzer-display-lifetime-elision-hints-enable "skip_trivial")
  (lsp-rust-analyzer-display-chaining-hints t)
  (lsp-rust-analyzer-display-parameter-hints t)
  (lsp-rust-analyzer-display-closure-return-type-hints t)
  (lsp-rust-analyzer-display-reborrow-hints t)
  (lsp-rust-analyzer-display-binding-mode-hints t)
  (lsp-rust-analyzer-display-lifetime-elision-hints-use-parameter-names t)
  (lsp-rust-analyzer-display-closing-brace-hints-min-lines 25)
  (lsp-rust-analyzer-experimental-proc-attr-macros t)
  :config
  (advice-add 'lsp--error :around #'my/lsp-ignore-benign-server-errors)
  (advice-add 'lsp--warn :around #'my/lsp-ignore-benign-server-errors)
  (lsp-enable-which-key-integration t)
  (define-key lsp-mode-map (kbd "C-c l a") #'lsp-execute-code-action)
  (define-key lsp-mode-map (kbd "C-c l r") #'lsp-rename)
  (define-key lsp-mode-map (kbd "C-c l f") #'lsp-format-buffer)
  (define-key lsp-mode-map (kbd "C-c l h") #'lsp-inlay-hints-mode)
  (define-key lsp-mode-map (kbd "C-c l d") #'lsp-find-definition)
  (define-key lsp-mode-map (kbd "C-c l i") #'lsp-find-implementation)
  (define-key lsp-mode-map (kbd "C-c l t") #'lsp-find-type-definition)
  (define-key lsp-mode-map (kbd "C-c l R") #'lsp-find-references)
  (define-key lsp-mode-map (kbd "C-c l s") #'lsp-treemacs-symbols)
  (define-key lsp-mode-map (kbd "C-c l e") #'lsp-treemacs-errors-list)
  (define-key lsp-mode-map (kbd "C-c l o") #'lsp-organize-imports))

(use-package lsp-ui
  :commands lsp-ui-mode
  :hook (lsp-mode . lsp-ui-mode)
  :custom
  (lsp-ui-doc-enable t)
  (lsp-ui-doc-show-with-cursor nil)
  (lsp-ui-doc-show-with-mouse nil)
  (lsp-ui-sideline-enable nil)
  (lsp-ui-sideline-show-hover nil)
  (lsp-ui-sideline-show-code-actions nil)
  (lsp-ui-peek-enable t)
  (lsp-ui-imenu-enable t))

(use-package lsp-treemacs
  :after lsp)

(provide 'init-lsp)
;;; init-lsp.el ends here
