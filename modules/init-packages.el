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

(use-package s :defer t)
(use-package dash :defer t)
(use-package avy :defer t)
(use-package pcre2el :defer t)
(use-package paredit :defer t)
(use-package corfu :defer t)
(use-package cape :defer t)
(use-package yasnippet :defer t)
(use-package yasnippet-snippets :defer t)
(use-package flycheck :defer t)
(use-package copilot :defer t)
(use-package nerd-icons :defer t)
(use-package nerd-icons-dired :defer t)
(use-package magit :defer t)
(use-package lsp-mode :defer t)
(use-package lsp-ui :defer t)
(use-package lsp-treemacs :defer t)
(use-package rust-mode :defer t)
(use-package typescript-mode :defer t)
(use-package web-mode :defer t)
(use-package nix-mode :defer t)

(use-package hel
  :vc (:url "https://github.com/anuvyklack/hel.git" :rev "main")
  :defer t
  :custom
  (hel-want-minibuffer nil)
  (inhibit-startup-screen t)
  :init
  (add-hook 'after-init-hook #'hel-mode))

(use-package dashboard
  :ensure t
  :demand t
  :custom
  (dashboard-startup-banner 'official)
  (dashboard-set-heading-icons t)
  (dashboard-set-file-icons t)
  (dashboard-items '((recents . 8)
                     (projects . 5)
                     (agenda . 5)))
  (initial-buffer-choice (lambda () (get-buffer-create "*dashboard*")))
  :config
  (dashboard-setup-startup-hook))

(provide 'init-packages)
;;; init-packages.el ends here
