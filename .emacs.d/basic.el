;; -*- lexical-binding: t; -*-


;;==========================================================
;; Basic Configuration
;;==========================================================
;; Disable the bell
(setq ring-bell-function 'ignore)
;; Always preserve scroll screen position
(setq-default scroll-preserve-screen-position t)
;; Faster scrolling
(setq fast-but-imprecise-scrolling t)
;; No silly tab sizes
(setq-default tab-width 4)
;; I don't like tabs
(setq-default indent-tabs-mode nil)
;; Disable toolbar
(tool-bar-mode -1)
;; Disable menu bar
(menu-bar-mode -1)
;; Disable scroll bars
(scroll-bar-mode -1)
;; Savehist mode makes vertico work better.
(savehist-mode +1)
;; Enable default windmove bindings.
(windmove-default-keybindings)
;; Enable repeat mode
(repeat-mode +1)
;; Global auto revert
(global-auto-revert-mode +1)
;; Apply auto revert to non-file buffers (E.g. dired).
(setq global-auto-revert-non-file-buffers t)
;; Use preferred cursor type
(setq-default cursor-type 'box)
;; Stop cursor blinks from stopping
(setq blink-cursor-blinks 0)
;; Have a longer time before the cursor starts blinking.
(setopt blink-cursor-delay 2.0)
;; Stop cursor from displaying in non selected windows
(setq-default cursor-in-non-selected-windows 'box)
;; Prevent the use of UI dialog boxes
(setq use-dialog-box nil)
;; Set repeat mode timeout
(setq repeat-exit-timeout 10)
;; Set repeat mode exit get
(setq repeat-exit-key "<RET>")
;; Set undo limit higher (Good for vundo)
(setq undo-limit (* 64 1024 1024)
      undo-strong-limit (* 96 1024 1024)
      undo-outer-limit (* 512 1024 1024))



;;==========================================================
;; Load path from shell
;;
;; Starts an interactive shell and moves environment vars
;; to emacs process environment.
;;
;; Needed because launching emacs from OS gui will not bring
;; in configuration from shell config files, which is needed
;; more often than not.
;;==========================================================
(when (memq system-type '(darwin gnu gnu/linux gnu/freebsd))
  (use-package exec-path-from-shell
    :ensure t
    :demand t
    :config
    (exec-path-from-shell-initialize)))


;;==========================================================
;; Setup basic display buffer alist rules
;;==========================================================
(defconst my/help-buffer-list
  '(help-mode Man-mode Info-mode apropos-mode))

(defun my/help-buffer-p (buf _action)
  (with-current-buffer buf
    (or
     (derived-mode-p my/help-buffer-list)
     (string-match "\\*Man.*?\\*" buf))))

;; Setup display buffer alist
(setq display-buffer-alist
      `(((derived-mode . prog-mode) .
         ((display-buffer-same-window display-buffer-use-least-recent-window) .
          ((mode . prog-mode))))

        (my/help-buffer-p . ((display-buffer-reuse-mode-window display-buffer-in-side-window) .
                             ((side . right)
                              (slot . 0)
                              (window-width . 75)
                              (preserve-size . (t . nil))
                              (mode . ,my/help-buffer-list))))

        ((derived-mode . compilation-mode). ((display-buffer-in-side-window) .
                                             ((side . bottom)
                                              (slot . -1)
                                              (window-height . 12)
                                              (preserve-size (nil . t))
                                              (mode . compilation-mode))))

        ("\\*xref\\*" . ((display-buffer-in-side-window) .
                         ((side . right)
                          (window-width . 75)
                          (preserve-size (t . nil))
                          (slot . 1))))))


;;==========================================================
;; Setup cache directories
;;
;; Puts cache, backup and lock files in their own separate
;; directories. This keeps actual project files uncluttered.
;;==========================================================
(let* ((cache-dir (expand-file-name "emacs/" (or (getenv "XDG_CACHE_HOME") "~/.cache")))
       (backup-dir (expand-file-name "backups/" cache-dir))
       (auto-save-dir (expand-file-name "auto-saves/" cache-dir))
       (lock-dir (expand-file-name "locks/" cache-dir)))
  (dolist (dir (list backup-dir auto-save-dir lock-dir))
    (make-directory dir t))
  (setq backup-directory-alist `(("." . ,backup-dir))
        auto-save-file-name-transforms `((".*" ,auto-save-dir t))
        lock-file-name-transforms      `((".*" ,lock-dir t))
        auto-save-list-file-prefix     (expand-file-name "sessions/.saves-" cache-dir)))


;; Configure compile mode
(setq compilation-scroll-output 'first-error
      compilation-skip-threshold 2)
