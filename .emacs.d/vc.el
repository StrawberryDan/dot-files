;; -*- lexical-binding: t; -*-


(use-package magit
  :ensure t
  :demand t
  :config
  (setq magit-display-buffer-function 'display-buffer)
  (setq magit-diff-refine-hunk 'all
        magit-diff-refine-ignore-whitespace t)
  (add-to-list 'display-buffer-alist
               '((derived-mode . magit-status-mode)
                 . ((display-buffer-reuse-mode-window
                     display-buffer-in-direction)
                    . ((direction . left)
                       (window . main)
                       (window-width . 75)
                       (preserve-size . (t . nil))
                       (dedicated . t)
                       (mode . magit-status-mode)))))
  (add-to-list 'display-buffer-alist
               '((derived-mode . magit-log-mode)
                 . ((display-buffer-use-least-recent-window) . ())))
  (add-to-list 'display-buffer-alist
               '((derived-mode . magit-revision-mode)
                 . ((display-buffer-use-least-recent-window) . ())))
  (magit-wip-mode +1)
  :bind
  ("C-x G" . magit-status-here))


(use-package magit-todos
  :ensure t
  :demand t
  :after magit
  :config
  (add-to-list 'display-buffer-alist
               '((derived-mode . magit-todos-list-mode) .
                 ((display-buffer-use-least-recent-window) .()))))


(use-package ediff
  :ensure t
  :config
  (setq ediff-window-setup-function #'ediff-setup-windows-plain
        ediff-split-window-function #'split-window-horizontally)
  (custom-theme-set-faces 'user
                          '(ediff-even-diff-A ((t . (:background "#282323"))))
                          '(ediff-even-diff-B ((t . (:background "#232823"))))
                          '(ediff-even-diff-C ((t . (:background "#232328"))))
                          '(ediff-odd-diff-A  ((t . (:background "#1e1b1b"))))
                          '(ediff-odd-diff-B  ((t . (:background "#1b1e1b"))))
                          '(ediff-odd-diff-C  ((t . (:background "#1b1b1e"))))))


(use-package diff-hl
  :ensure t
  :demand t
  :config
  (global-diff-hl-mode +1)
  (diff-hl-flydiff-mode +1)
  (with-eval-after-load 'magit
    (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh))
  :hook
  ((dired-mode . diff-hl-dired-mode)))
