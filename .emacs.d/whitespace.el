;; -*- lexical-binding: t; -*-


(defun my/blend-colors (c1 c2 a)
  (let* ((hsl1 (apply #'color-rgb-to-hsl (color-name-to-rgb c1)))
         (hsl2 (apply #'color-rgb-to-hsl (color-name-to-rgb c2)))
         (blended (cl-mapcar (lambda (x y) (+ (* x (- 1.0 a))
                                              (* y a)))
                             hsl1 hsl2)))
    (apply #'color-rgb-to-hex (append (apply #'color-hsl-to-rgb blended) '(2)))))

(defcustom my/whitespace-color-blending 0.66
  "Blending factor with which to blend \
the foreground and the background color \
applied to whitespace faces")

(defun my/correct-whitespace-colors (&rest _args)
  (interactive)
  (let* ((fg (face-foreground 'default))
         (bg (face-background 'default))
         (fg2 (my/blend-colors fg bg my/whitespace-color-blending)))
    (custom-theme-set-faces 'user
                            `(whitespace-space   ((t . (:foreground ,fg2
                                                        :inherit default)))
                                                 t "Match default")
                            `(whitespace-tab     ((t . (:foreground ,fg2
                                                        :inherit default)))
                                                 t "Match default")
                            `(whitespace-newline ((t . (:foreground ,fg2
                                                        :inherit default)))
                                                 t "Match default"))))

(add-hook 'enable-theme-functions #'my/correct-whitespace-colors)
(add-hook 'disable-theme-functions #'my/correct-whitespace-colors)


(use-package whitespace
  :ensure nil
  :demand t
  :init
  ;; Whitespace styling
  (setq whitespace-line-column 80
        whitespace-style '(face trailing tabs spaces lines-char
                           newline space-mark tab-mark newline-mark)))
