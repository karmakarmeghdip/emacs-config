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

(use-package corfu
  :init
  (global-corfu-mode 1)
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 1)
  (corfu-cycle t)
  (corfu-preview-current nil)
  (corfu-quit-no-match 'separator))

(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-file))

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
  (lsp-enable-snippet t)
  (lsp-enable-symbol-highlighting t)
  (lsp-idle-delay 0.5)
  (lsp-headerline-breadcrumb-enable t)
  (lsp-lens-enable t)
  (lsp-enable-on-type-formatting t)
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
  (lsp-ui-doc-show-with-cursor t)
  (lsp-ui-doc-show-with-mouse nil)
  (lsp-ui-sideline-enable t)
  (lsp-ui-sideline-show-hover t)
  (lsp-ui-sideline-show-code-actions t)
  (lsp-ui-peek-enable t)
  (lsp-ui-imenu-enable t))

(use-package lsp-treemacs
  :after lsp)

(provide 'init-lsp)
;;; init-lsp.el ends here
