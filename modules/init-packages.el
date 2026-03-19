;;; init-packages.el -*- lexical-binding: t; no-byte-compile: t; -*-

(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

(use-package s)
(use-package dash)
(use-package avy)
(use-package pcre2el)
(use-package paredit)
(use-package corfu)
(use-package cape)
(use-package yasnippet)
(use-package yasnippet-snippets)
(use-package flycheck)
(use-package lsp-mode)
(use-package lsp-ui)
(use-package lsp-treemacs)
(use-package rust-mode)
(use-package typescript-mode)
(use-package web-mode)
(use-package nix-mode)

(use-package hel
  :vc (:url "https://github.com/anuvyklack/hel.git" :rev "main")
  :custom
  (hel-want-minibuffer nil)
  (inhibit-startup-screen t)
  :config
  (hel-mode 1))

(use-package dashboard
  :ensure t
  :config
  (dashboard-setup-startup-hook))

(provide 'init-packages)
;;; init-packages.el ends here
