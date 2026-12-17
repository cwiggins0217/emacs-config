;;; init-org-new.el -- new org config -*- lexical-binding: t -*-

(require 'org)
(require 'org-id)
(require 'org-capture)
(require 'org-agenda)

(setq org-directory (expand-file-name "~/org/"))

(setq org-default-notes-file
      (expand-file-name "inbox.org" org-directory))

(setq org-agenda-files
      '("~/org/inbox.org"
        "~/org/tasks.org"
        "~/org/projects.org"))

;; global bindings
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)
(global-set-key (kbd "C-c l") #'org-store-link)

(setq org-todo-keywords
      '((sequence
         "TODO(t)"
         "NEXT(n)"
         "WAITING(w@/!)"
         "|"
         "DONE(d!)"
         "CANCELLED(c@)")))

;; record task history
(setq org-log-done 'time
      org-log-into-drawer t)

;; persistent heading links
(setq org-id-link-to-org-use-id
      'create-if-interactive-and-no-custom-id)

;; Display
(setq org-startup-folded 'context
      org-startup-indented t
      org-hide-leading-stars t
      org-hide-emphasis-markers t
      org-pretty-entities t
      org-ellipsis " ▾")

;; Agenda
(setq org-agenda-span 7
      org-agenda-start-on-weekday nil
      org-agenda-window-setup 'current-window
      org-deadline-warning-days 7)

;; refiling
(setq org-refile-targets
      '(("~/org/tasks.org" :maxlevel . 2)
        ("~/org/projects.org" :maxlevel . 3)))

(setq org-refile-use-outline-path 'file
      org-outlin-path-complete-in-steps nil)

;; Capture Templates
(setq org-capture-templates
      '(("i" "Idea" entry
         (file "~/org/inbox.org")
         "* %?\n%U\n\n"
         :empty-lines 1)

        ("t" "Task" entry
         (file+headline "~/org/tasks.org" "Inbox")
         "* TODO %?\n%U\n"
         :empty-lines 1)

        ("n" "Contextual note" entry
         (file "~/org/inbox.org")
         "* %?\n%U\n\nSource: %a\n\n"
         :empty-lines 1)

        ("j" "Journal" entry
         (file+olp+datetree "~/org/journal.org")
         "* %<%H:%M> %?\n"
         :empty-lines 1)

        ("b" "Book or article" entry
         (file+headline "~/org/inbox.org" "Reading")
         "* %^{Title}\n%U\n\nSource: %^{Source}\n\n%?"
         :empty-lines 1)))

;; custom dashboard
(setq org-agenda-custom-commands
      '(("d" "Daily Dashboard"
         ((agenda ""
                  ((org-agenda-span 1)
                   (org-agenda-overriding-header
                    "TODAY")))
          (todo "NEXT"
                ((org-agenda-span 1)
                 (org-agenda-overriding-header
                  "NEXT ACTIONS")))

          (todo "WAITING"
                ((org-agenda-overriding-header
                  "WAITING ON")))

          (todo "TODO"
                ((org-agenda-overriding-header
                  "BACKLOG")))))))

;; reading and writing
(add-hook 'org-mode-hook #'visual-line-mode)

(use-package org-modern
  :ensure t
  :after org
  :hook
  (org-mode . org-modern-mode)
  (org-agenda-finalize . org-modern-agenda))

(provide 'init-org-new)
;;; init-org-new.el ends here
