;;; early-init.el -- performance tweaks, mostly -*- lexical-binding: t -*-

(setq gc-cons-threshold 100000000) ;;

;; improve perfomance with lsp 
(setq read-process-output-max (* 1024 1024));; 1 MB


(setenv "LSP_USE_PLISTS" "true")
(setq lsp-use-plists t)

;; disable "file-name-handler-alist", then enable later for speed
(defvar startup/file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist startup/file-name-handler-alist)
            (makunbound 'startup/file-name-handler-alist)))

;; load packages when needed
(setq use-package-always-defer t)

(setq
 inhibit-splash-screen t
 inhibit-startup-screen t
 inhibit-startup-message t
 inhibit-startup-buffer-menu t)

(setq
 mode-line-format nil
 make-backup-files nil
 backup-directory-alist '((".*" . "~/.local/share/Trash/files")))

;; set up scratch buffer to open with 'fundamental-mode'
(setq initial-major-mode 'fundamental-mode)

