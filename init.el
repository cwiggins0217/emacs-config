;;; init.el --- Modular configuration, setup elpaca -*- lexical-binding: t; -*-
;; supported target: emacs 30+, gui emacs
;;(setq native-comp-speed 3)
;;(native-compile-async "/usr/lib/emacs/30.2/native-lisp" 'recursively)
;;(setq native-comp-compiler-options '("-march=znver3" "-Ofast" "-g0" "-fno-finite-math-only" "-fgraphite-identity" "-floop-nest-optimize" "-fdevirtualize-at-ltrans" "-fipa-pta" "-fno-semantic-interposition" "-flto=auto" "-fuse-linker-plugin"))
;;(setq native-comp-driver-options '("-march=znver3" "-Ofast" "-g0" "-fno-finite-math-only" "-fgraphite-identity" "-floop-nest-optimize" "-fdevirtualize-at-ltrans" "-fipa-pta" "-fno-semantic-interposition" "-flto=auto" "-fuse-linker-plugin"))

(setq user-full-name (or user-full-name "Christopher Wiggins"))
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; elpaca bootstrap, upstream v0.12
(defvar elpaca-installer-version 0.12)
(defvar elpaca-directory (expand-file-name "elpaca/" user-emacs-directory))
(defvar elpaca-builds-directory (expand-file-name "builds/" elpaca-directory))
(defvar elpaca-sources-directory (expand-file-name "sources/" elpaca-directory))
(defvar elpaca-order '(elpaca :repo "https://github.com/progfolio/elpaca.git"
                              :ref nil :depth 1 :inherit ignore
                              :files (:defaults "elpaca-test.el" (:exclude "extensions")) 
                              :build (:not elpaca-activate)))
(let* ((repo (expand-file-name "elpaca/" elpaca-sources-directory))
       (build (expand-file-name "elpaca/" elpaca-builds-directory))
       (order (cdr elpaca-order))
       (default-directory repo))
  (add-to-list 'load-path (if (file-exists-p build) build repo))
  (unless (file-exists-p repo)
    (make-directory repo t)
    (when (<= emacs-major-version 28) (require 'subr-x))
    (condition-case-unless-debug err
	(if-let* ((buffer (pop-to-buffer-same-window "*elpaca-bootstrap*"))
		  ((zerop (apply #'call-process `("git" nil, buffer t "clone"
						  ,@(when-let* ((depth (plist-get order :depth)))
						      (list (format "--depth=%d" depth) "--no-single-branch"))
						  ,(plist-get order :repo ) ,repo))))
		  ((zerop (call-process "git" nil buffer t "checkout"
					(or (plist-get order :ref) "--"))))
		  (emacs (concat invocation-directory invocation-name))
		  ((zerop (call-process emacs nil buffer nil "-Q" "-L" "." "--batch"
					"--eval" "(byte-recompile-directory \".\" 0'force)")))
		  ((require 'elpaca))
		  ((elpaca-generate-autoloads "elpaca" repo)))
	    (progn (message "%s" (buffer-string)) (kill-buffer buffer))
	  (error "%s" (with-current-buffer buffer (buffer-string))))
      ((error) (warn "%s" err) (delete-directory repo 'recursive))))
  (unless (require 'elpaca-autoloads nil t)
    (require 'elpaca)
    (elpaca-generate-autoloads "elpaca" repo)
    (let ((load-source-file-function nil)) (load "./elpaca-autoloads"))))
(add-hook 'after-init-hook #'elpaca-process-queues)
(elpaca `(,@elpaca-order))

(elpaca elpaca-use-package (elpaca-use-package-mode))
(elpaca-wait)
(require 'use-package)
(setq use-package-compute-statistics t)
;; ensure compat and transient is available... most packages don't work without this
(elpaca compat)
(elpaca transient)
(elpaca-wait)
(setq use-package-always-ensure nil)

(require 'init-core)
(require 'init-ui)
(require 'init-completion)
;;(require 'init-org)
(require 'init-org-new)
;;(require 'init-roam)
;;(require 'init-knowledge)
(require 'init-sysadmin)
(require 'init-cloud)
(require 'init-development)
(require 'init-newsticker)

;; have tramp respect existing ssh connection-sharing config
(with-eval-after-load 'tramp
  (setq tramp-default-method "ssh"
        tramp-use-connection-share nil
        tramp-verbose 3))

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(add-hook 'elpaca-after-init-hook
	  (lambda () (load custom-file 'noerror)))

(setq auto-save-default t
      auto-save-interval 100
      auto-save-timeout 15)

(savehist-mode 1)
(save-place-mode 1)
(recentf-mode 1)

(setq desktop-save 'if-exists)
(desktop-save-mode 1)

;;; init.el ends here
