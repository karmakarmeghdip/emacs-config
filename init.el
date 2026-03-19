;;; init.el -*- lexical-binding: t; no-byte-compile: t; -*-
(add-to-list 'load-path (expand-file-name "modules" user-emacs-directory))
(add-to-list 'load-path (expand-file-name "languages" user-emacs-directory))

(require 'init-editor)
(require 'init-packages)
(require 'init-ui)
(require 'init-lsp)
(require 'init-navigation)
(require 'init-rust)
(require 'init-typescript)
(require 'init-nix)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file nil 'nomessage))

(add-hook
 'emacs-startup-hook
 (lambda ()
   (message "Emacs loaded in %.2fs with %d GCs."
            (float-time (time-subtract after-init-time before-init-time))
            gcs-done)))

;;; init.el ends here
