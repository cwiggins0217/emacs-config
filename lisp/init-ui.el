;;; init-ui.el --- graphical UI -*- lexical-binding: t; -*-
(fringe-mode 0)
(add-to-list 'default-frame-alist '(internal-border-width . 0))
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1 )
(setq visible-bell nil
      scroll-conservatively 101)
(global-hl-line-mode 1)
(global-display-line-numbers-mode -1)
(show-paren-mode 1)

(add-to-list 'custom-theme-load-path "~/.emacs.d/themes/")
(load-theme 'afterhours t)

;; (use-package zenburn-theme
;;   :ensure t
;;   :init
;;  (load-theme 'zenburn t))

(use-package rainbow-delimiters
  :ensure t
  :init
  (add-hook 'prog-mode-hook #'rainbow-delimiters-mode))

(setq-default indent-tabs-mode nil)

(custom-set-faces
 ;; default font for all text
 '(default ((t (:family "IoskeleyMonoNL Nerd Font Mono" :height 160))))
 '(fixed-pitch ((t (:family "IoskeleyMonoNL Nerd Font Mono" :height 100))))

 ;; mode line font
 '(mode-line ((t (:family "IoskeleyMonoNL Nerd Font Mono" :weight semibold))))

 ;; italic comments
 '(font-lock-function-name-face ((t (:family "IoskeleyMonoNL Nerd Font Mono" :slant italic))))
 '(font-lock-variable-name-face ((t (:family "IoskeleyMonoNL Nerd Font Mono" :weight semibold)))))

;; padding
(add-to-list 'default-frame-alist '(internal-border-width . 18))
(set-frame-parameter nil 'internal-border-width 18)

(use-package colorful-mode
  :ensure t
  :hook (prog-mode text-mode))

(provide 'init-ui)
;;; init-ui.el ends here
