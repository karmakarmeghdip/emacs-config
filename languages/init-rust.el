;;; init-rust.el -*- lexical-binding: t; no-byte-compile: t; -*-

(use-package rust-mode
  :mode "\\.rs\\'"
  :hook ((rust-mode . lsp-deferred)
         (rust-mode . lsp-inlay-hints-mode))
  :custom
  (rust-format-on-save t))

(provide 'init-rust)
;;; init-rust.el ends here
