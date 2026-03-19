;;; init-nix.el -*- lexical-binding: t; no-byte-compile: t; -*-

(use-package nix-mode
  :mode "\\.nix\\'"
  :hook (nix-mode . lsp-deferred)
  :custom
  (nix-indent-function 'nix-indent-line))

(with-eval-after-load 'lsp-mode
  (setq lsp-nix-nixd-server-path "nixd"
        lsp-nix-nixd-formatting-command ["nixfmt"]))

(provide 'init-nix)
;;; init-nix.el ends here
