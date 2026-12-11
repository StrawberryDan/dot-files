;; -*- lexical-binding: t -*-


;;==============================================================================
;; Code Keymap
;;==============================================================================
(defvar-keymap my/code-map
  :name "Code Map"
  :prefix t
  :doc "Code Commands")
(keymap-global-set "C-c c" my/code-map)
(keymap-global-set "<f8> c" my/code-map)


;;==============================================================================
;; Find Keymap
;;==============================================================================
(defvar-keymap my/find-map
  :name "Find Map"
  :prefix t
  :doc "Find Commands")
(keymap-global-set "C-c f" my/find-map)
(keymap-global-set "<f8> f" my/find-map)


;;==============================================================================
;; Goto Keymap
;;==============================================================================
(defvar-keymap my/goto-map
  :name "Goto Map"
  :prefix t
  :doc "Find Commands")
(keymap-global-set "C-c g" my/goto-map)
(keymap-global-set "<f8> g" my/goto-map)


;;==============================================================================
;; Mark Keymap
;;==============================================================================
(defvar-keymap my/mark-map
  :name "Mark Map"
  :prefix t
  :doc "Mark Commands"
  "b" #'mark-whole-buffer
  "s" #'mark-sexp
  "f" #'mark-defun)
(keymap-global-set "C-c m" my/mark-map)
(keymap-global-set "<f8> m" my/mark-map)


;;==============================================================================
;; Window Resize Keymap
;;==============================================================================
(defvar-keymap my/window-resize-keymap
  :name "Window Resize Map"
  :prefix t
  :doc  "Commands for resizing windows"
  :repeat t
  "<left>"  (lambda () (interactive) (window-resize (selected-window) -1   t))
  "<right>" (lambda () (interactive) (window-resize (selected-window) +1   t))
  "<up>"    (lambda () (interactive) (window-resize (selected-window) +1 nil))
  "<down>"  (lambda () (interactive) (window-resize (selected-window) -1 nil))
  "S-<left>"  (lambda () (interactive) (window-resize (selected-window) -5   t))
  "S-<right>" (lambda () (interactive) (window-resize (selected-window) +5   t))
  "S-<up>"    (lambda () (interactive) (window-resize (selected-window) +5 nil))
  "S-<down>"  (lambda () (interactive) (window-resize (selected-window) -5 nil))
  "C-S-<left>"  (lambda () (interactive) (window-resize (selected-window) -20   t))
  "C-S-<right>" (lambda () (interactive) (window-resize (selected-window) +20   t))
  "C-S-<up>"    (lambda () (interactive) (window-resize (selected-window) +20 nil))
  "C-S-<down>"  (lambda () (interactive) (window-resize (selected-window) -20 nil))
  "e"           (lambda () (interactive)
                  (setq my/font-size-adjust (+ my/font-size-adjust +5))
                  (my/adjust-text-size-for-monitor)
                  (message "Font Size Adjust: %s" my/font-size-adjust))
  "d"           (lambda () (interactive)
                  (setq my/font-size-adjust (+ my/font-size-adjust -5))
                  (my/adjust-text-size-for-monitor)
                  (message "Font Size Adjust: %s" my/font-size-adjust)))


;;==============================================================================
;; Window Keymap
;;==============================================================================
(defvar-keymap my/window-map
  :name "Window Map"
  :prefix t
  :doc "Windowing Commands"
  "t" #'tab-window-detach
  "r" (lambda () (interactive) (set-transient-map my/window-resize-keymap t nil "Window Resize Map" 2.0)))
(keymap-global-set "C-c w" my/window-map)
(keymap-global-set "<f8> w" my/window-map)
