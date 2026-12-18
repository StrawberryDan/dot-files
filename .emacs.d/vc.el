;; -*- lexical-binding: t; -*-


(require 'my-color)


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


(defvar my/ediff-color-A "#FF0000")
(defvar my/ediff-color-B "#FFFF00")
(defvar my/ediff-color-C "#00FF00")

(defvar my/ediff-blend-fine    0.80)
(defvar my/ediff-blend-current 0.80)
(defvar my/ediff-blend-even    0.40)
(defvar my/ediff-blend-odd     0.40)

(defun my/ediff-diff-face-shift-blend (face)
  (pcase (symbol-name face)
    ((pred (string-prefix-p "ediff-fine"))    0.20)
    ((pred (string-prefix-p "ediff-current")) 0.00)
    ((pred (string-prefix-p "ediff-even"))    0.50)
    ((pred (string-prefix-p "ediff-odd"))     0.50)))

(defun my/ediff-diff-face-shift-color (face)
  (pcase (symbol-name face)
    ((pred (string-prefix-p "ediff-fine"))    "#000000")
    ((pred (string-prefix-p "ediff-current")) nil)
    ((pred (string-prefix-p "ediff-even"))    "#FFFFFF")
    ((pred (string-prefix-p "ediff-odd"))     "#888888")))

(defun my/ediff-diff-face-target-color (face)
  (pcase (symbol-name face)
    ((pred (string-suffix-p "-A")) my/ediff-color-A)
    ((pred (string-suffix-p "-B")) my/ediff-color-B)
    ((pred (string-suffix-p "-C")) my/ediff-color-C)))

(defun my/ediff-diff-face-blend-factor (face)
  (pcase (symbol-name face)
    ((pred (string-prefix-p "ediff-fine"))    my/ediff-blend-fine)
    ((pred (string-prefix-p "ediff-current")) my/ediff-blend-current)
    ((pred (string-prefix-p "ediff-even"))    my/ediff-blend-even)
    ((pred (string-prefix-p "ediff-odd"))     my/ediff-blend-odd)))

(defun my/set-ediff-diff-face (face)
  (let* ((target-color (my/ediff-diff-face-target-color face))
         (shift-color  (my/ediff-diff-face-shift-color face))
         (blend-factor (my/ediff-diff-face-blend-factor face))
         (bg (my/blend-colors (face-background 'default) (my/blend-colors target-color (or shift-color target-color) (my/ediff-diff-face-shift-blend face)) blend-factor))
         (fg (readable-foreground-color bg)))
    (custom-theme-set-faces 'user
                            `(,face ((t . (:foreground ,fg :background ,bg :inherit default)))))))

(defun my/correct-ediff-face-colors (&rest _ignore)
  (interactive)
  (let* ((fg (face-foreground 'default))
         (bg (face-background 'default)))
    (my/set-ediff-diff-face 'ediff-fine-diff-A)
    (my/set-ediff-diff-face 'ediff-fine-diff-B)
    (my/set-ediff-diff-face 'ediff-fine-diff-C)
    (my/set-ediff-diff-face 'ediff-current-diff-A)
    (my/set-ediff-diff-face 'ediff-current-diff-B)
    (my/set-ediff-diff-face 'ediff-current-diff-C)
    (my/set-ediff-diff-face 'ediff-even-diff-A)
    (my/set-ediff-diff-face 'ediff-even-diff-B)
    (my/set-ediff-diff-face 'ediff-even-diff-C)
    (my/set-ediff-diff-face 'ediff-odd-diff-A)
    (my/set-ediff-diff-face 'ediff-odd-diff-B)
    (my/set-ediff-diff-face 'ediff-odd-diff-C)))

(add-hook 'enable-theme-functions  #'my/correct-ediff-face-colors)
(add-hook 'disable-theme-functions #'my/correct-ediff-face-colors)
(add-hook 'ediff-mode-hook #'my/correct-whitespace-colors)


(use-package diff-hl
  :ensure t
  :demand t
  :config
  (setq diff-hl-update-async t
        diff-hl-flydiff-delay 1.0)
  (global-diff-hl-mode +1)
  (diff-hl-flydiff-mode +1)
  (with-eval-after-load 'magit
    (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh))
  :hook
  ((dired-mode . diff-hl-dired-mode)))
