;;; -*- lexical-binding: t; -*-
(use-package org
  :straight (:type built-in)
  :hook ((org-mode . org-indent-mode)
         (org-mode . visual-line-mode))
  :config
  (setq org-ellipsis " 󱞱"
        org-pretty-entities t
        org-confirm-babel-evaluate nil
        org-highest-priority 1
        org-lowest-priority 4
        org-default-priority 4))

(use-package org-fancy-priorities
  :hook (org-mode . org-fancy-priorities-mode)
  :config
  (setq org-fancy-priorities-list '((?1 . "[High]")
                                    (?2 . "[Medium]")
                                    (?3 . "[Low]")
                                    (?4 . "[Backlog]"))))

(use-package textui
  :straight (:host github :repo "yibie/textui"
                   :build (:not compile native-compile))
  :defer t)

(use-package org-table-widget
  :straight (:host github :repo "yibie/org-table-widget"
                   :build (:not compile native-compile))
  :defer t)

(add-hook 'org-mode-hook
          (lambda ()
            (require 'textui)
            (require 'org-table-widget)
            (org-table-widget-mode)))

(use-package org-table-sticky-header
  :hook (org-mode . org-table-sticky-header-mode))

(use-package org-super-agenda
  :hook (org-agenda-mode . org-super-agenda-mode))

(use-package org-rich-yank
  :commands org-rich-yank)

(use-package org-autolist
  :straight (:host github :repo "ucizi-turintech/org-autolist" :branch "master")
  :hook (org-mode . org-autolist-mode))

(use-package org-download
  :commands (org-download-clipboard org-download-yank)
  :config (setq-default org-download-image-dir "~/Org/assets/images"))

(use-package org-auto-tangle
  :hook (org-mode . org-auto-tangle-mode)
  :config (setq org-auto-tangle-default t))

(use-package ob-nix :defer t)
(use-package ob-go :defer t)
(use-package ob-kotlin :defer t)
(use-package ob-rust :defer t)
(use-package ob-typescript :defer t)

(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((emacs-lisp . t)
     (python . t)
     (shell . t)
     (js . t)
     (C . t)
     (lua . t)
     (nix . t)
     (go . t)
     (kotlin . t)
     (rust . t)
     (typescript . t))))
