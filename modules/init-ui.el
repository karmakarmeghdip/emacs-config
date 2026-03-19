;;; init-ui.el -*- lexical-binding: t; no-byte-compile: t; -*-

(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t))

(use-package gruvbox-theme)

(use-package nerd-icons)

(use-package doom-modeline
  :init
  (doom-modeline-mode 1)
  :custom
  (doom-modeline-height 35)
  (doom-modeline-bar-width 3))

(defun my/hel-cursor-color-for-theme ()
  "Return a cursor color that follows the active theme."
  (let ((color (face-attribute 'cursor :background nil t)))
    (if (and (stringp color) (> (length color) 0))
        color
      (or (frame-parameter nil 'cursor-color)
          "#f5c2e7"))))

(defun my/hel-sync-cursor-with-theme (&rest _)
  "Sync Hel cursor color with the current theme's cursor face."
  (let ((color (my/hel-cursor-color-for-theme)))
    (setq hel-normal-state-cursor `(bar ,color)
          hel-insert-state-cursor `(box ,color))
    (when (fboundp 'hel-update-cursor)
      (hel-update-cursor))))

(add-hook 'after-init-hook #'my/hel-sync-cursor-with-theme)
(if (boundp 'after-load-theme-hook)
    (add-hook 'after-load-theme-hook #'my/hel-sync-cursor-with-theme)
  (advice-add 'load-theme :after #'my/hel-sync-cursor-with-theme))

(provide 'init-ui)
;;; init-ui.el ends here
