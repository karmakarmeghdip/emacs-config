;;; init.el -*- lexical-binding: t; no-byte-compile: t; -*-

(add-to-list 'load-path (expand-file-name "modules" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "languages" user-emacs-directory))

(require 'init-packages)
(require 'init-lsp)
(require 'init-navigation)
(require 'init-editor)
(require 'init-ui)
(require 'init-rust)
(require 'init-typescript)
(require 'init-nix)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file nil 'nomessage))

;;; init.el ends here
