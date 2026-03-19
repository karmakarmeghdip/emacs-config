;;; init-typescript.el -*- lexical-binding: t; no-byte-compile: t; -*-

(defun my/typescript-mode-setup ()
  "Enable LSP and inlay hints for TypeScript buffers."
  (lsp-deferred)
  (when (fboundp 'lsp-inlay-hints-mode)
    (lsp-inlay-hints-mode 1)))

(use-package typescript-mode
  :mode "\\.ts\\'"
  :hook (typescript-mode . my/typescript-mode-setup)
  :custom
  (typescript-indent-level 2))

(use-package web-mode
  :mode "\\.tsx\\'"
  :hook (web-mode . my/web-mode-setup))

(defun my/web-mode-setup ()
  "Enable LSP for TSX files in web-mode."
  (when (and buffer-file-name
             (string-match-p "\\.tsx\\'" buffer-file-name))
    (setq-local web-mode-code-indent-offset 2
                web-mode-markup-indent-offset 2
                web-mode-css-indent-offset 2)
    (lsp-deferred)
    (when (fboundp 'lsp-inlay-hints-mode)
      (lsp-inlay-hints-mode 1))))

(with-eval-after-load 'lsp-mode
  (setq lsp-clients-typescript-server "vtsls"
        lsp-clients-typescript-server-args '("--stdio")))

(provide 'init-typescript)
;;; init-typescript.el ends here
