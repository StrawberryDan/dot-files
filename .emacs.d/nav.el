;; -*- lexical-binding: t; -*-


;;==========================================================
;; Navigation
;;==========================================================
(use-package winner
  :ensure nil
  :init
  (winner-mode 1))


(use-package gumshoe
  :ensure t
  :demand t
  :config
  (setopt gumshoe-backlog-type 'tree)
  (setopt gumshoe-footprint-radius 40)
  (setopt gumshoe-follow-distance 30)
  (setopt gumshoe-footprint-strategy 'delete-overlapping)
  (setopt gumshoe-context-prefer-same-window t)
  (global-gumshoe-mode +1)

  ;; Add backtracking forward/back to pulsar pulse functions
  (with-eval-after-load 'pulsar
    (add-to-list 'pulsar-pulse-functions 'gumshoe-backtracking-back)
    (add-to-list 'pulsar-pulse-functions 'gumshoe-backtracking-forward))

  ;; Disable the message function when calling gumshoe--init-backtracking
  ;;
  ;; init-backtracking is very slow, as some debug printing is left in.
  ;; In this block, we temporarily replace the message function with the
  ;; ignore function whilst init-backtracking runs.
  (advice-add 'gumshoe--init-backtracking :around
              (lambda (orig &rest args)
                (cl-letf (((symbol-function 'message) #'ignore))
                  (apply orig args))))

  :bind
  ("C-c x" . gumshoe-win-backtrack)
  ("C-c X" . gumshoe-backtrack)
  ("C-c C-x" . gumshoe-buf-backtrack)
  ( :map gumshoe-backtracking-mode-map
    ("<left>"  . gumshoe-backtracking-back)
    ("<right>" . gumshoe-backtracking-forward)))


(use-package avy
  :ensure t
  :demand t
  :config
  (setq avy-all-windows nil
        avy-all-windows-alt t
        avy-style 'at
        avy-background t
        avy-case-fold-search nil
        avy-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l ?\;))
  (with-eval-after-load 'pulsar
    (add-to-list 'pulsar-pulse-functions 'avy-goto-word-1)
    (add-to-list 'pulsar-pulse-functions 'avy-goto-line)
    (add-to-list 'pulsar-pulse-functions 'avy-goto-char-timer))
  :bind
  ( :map my/goto-map
    ("g" . avy-goto-char-timer)
    ("l" . avy-goto-line)
    ("w" . avy-goto-word-1)
    ("c" . avy-goto-char)
    ("C" . avy-goto-char-in-line)))


(use-package ace-window
  :ensure t
  :preface
  (defun my/ace-move-window ()
    (interactive)
    (require 'ace-window)
    (aw-select "Ace - Move Window"
               #'aw-move-window))
  (defun my/ace-copy-window ()
    (interactive)
    (require 'ace-window)
    (aw-select "Ace - Copy Window"
               #'aw-copy-window))
  :config
  (setq aw-dispatch-always t
        aw-keys '(?a ?s ?d ?f ?j ?k ?l ?q ?w ?e ?r ?t ?y ?u ?i ?o ?p)
        aw-dispatch-alist nil)
  (custom-theme-set-faces 'user
                          '(aw-leading-char-face
                            ((t . ( :foreground "#FF0000"
                                    :height 4.0)))))
  :bind
  ( :map my/window-map
    ("w" . ace-select-window)
    ("m" . my/ace-move-window)
    ("M" . ace-swap-window)
    ("c" . my/ace-copy-window)
    ("k" . ace-delete-window)
    ("K" . ace-delete-other-windows)))


(use-package consult
  :ensure t
  :demand t
  :bind
  ( :map my/find-map
    ("b" . consult-buffer)
    ("B" . consult-project-buffer)
    ("l" . consult-line)
    ("L" . consult-line-multi)))


(use-package consult-imenu
  :bind
  ( :map my/goto-map
    ("f" . consult-imenu) ))


(use-package consult-eglot
  :ensure t
  :bind
  ( :map my/find-map
    ("s" . consult-eglot-symbols)))


(use-package affe
  :ensure t
  :config
  (setopt affe-count 200)
  :bind
  ( :map my/find-map
    ("f" . affe-find)
    ("g" . affe-grep)))


(use-package rg
  :ensure t
  :demand t)


(use-package multiple-cursors
  :ensure t
  :demand t
  :bind
  ( :map my/mark-map
    ("n" . mc/mark-next-like-this)
    ("N" . mc/unmark-next-like-this)
    ("C-n" . mc/mark-next-word-like-this)
    ("M-n" . mc/mark-next-symbol-like-this)
    :repeat-map my/mark-map-repeat
    ("n" . mc/mark-next-like-this)
    ("N" . mc/unmark-next-like-this)
    ("C-n" . mc/mark-next-word-like-this)
    ("M-n" . mc/mark-next-symbol-like-this)))


(use-package vundo
  :ensure t
  :demand t
  :bind
  ("C-c z" . vundo))


(use-package pulsar
  :ensure t
  :demand t
  :config
  (pulsar-global-mode +1)
  :hook (focus-in . pulsar-pulse-line)
  :bind ("<f5>" . pulsar-pulse-line))


(use-package find-file
  :demand t
  :bind
  ( :map my/goto-map
    ("o" . ff-find-other-file)))


(use-package breadcrumb
  :ensure t
  :demand t
  :config
  (breadcrumb-mode +1)
  (breadcrumb-opinionated-mode +1))


(use-package citre
  :ensure t
  :demand t
  :bind
  ( :map my/code-map
    ("p" . citre-peek)
    ("P" . citre-ace-peek)
    ("C-p" . citre-peek-reference)
    ("C-P" . citre-ace-peek-reference)))
