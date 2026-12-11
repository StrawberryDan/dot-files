;; -*- lexical-binding: t; -*-

(require 'cl-lib)
(require 'color)


(defun my/blend-colors (c1 c2 a)
  (let* ((rgb1 (color-name-to-rgb c1))
         (rgb2 (color-name-to-rgb c2))
         (blended (cl-mapcar (lambda (x y) (+ (* x (- 1.0 a))
                                              (* y a)))
                             rgb1 rgb2)))
    (apply #'color-rgb-to-hex (append blended '(2)))))


(provide 'my-color)
