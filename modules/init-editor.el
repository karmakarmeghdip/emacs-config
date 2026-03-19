;;; init-editor.el -*- lexical-binding: t; no-byte-compile: t; -*-

(set-face-attribute 'default nil
                    :font "ZedMono NFM"
                    :height 140)

(when (eq system-type 'windows-nt)
  (when-let ((ps (or (executable-find "pwsh")
                     (executable-find "pwsh.exe")
                     (executable-find "powershell")
                     (executable-find "powershell.exe"))))
    (setq explicit-shell-file-name ps
          shell-file-name ps
          shell-command-switch "-Command"
          explicit-pwsh-args '("-NoLogo" "-NoProfile")
          explicit-powershell-args '("-NoLogo" "-NoProfile"))))

(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(setq inhibit-startup-message t)

(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)

(provide 'init-editor)
;;; init-editor.el ends here
