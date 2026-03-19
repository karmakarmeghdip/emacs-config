;;; init-rust.el -*- lexical-binding: t; no-byte-compile: t; -*-

(defun my/rust-mode-setup ()
  "Enable LSP and inlay hints for Rust buffers."
  (lsp-deferred)
  (when (fboundp 'lsp-inlay-hints-mode)
    (lsp-inlay-hints-mode 1)))

(use-package rust-mode
  :mode "\\.rs\\'"
  :hook (rust-mode . my/rust-mode-setup)
  :custom
  (rust-format-on-save t))

(provide 'init-rust)
;;; init-rust.el ends here
