;; -*- lexical-binding: t; -*-


(use-package transient
  :config
  (setq transient-display-buffer-action
        '((display-buffer-below-selected)
          . ((dedicated . t)))))


(use-package tramp
  :ensure t
  :demand t)


(use-package dirvish
  :ensure t
  :config
  (dirvish-override-dired-mode))


(use-package eat
  :ensure t
  :preface
  (defun my/eat-mode-hook ()
    (setq-local scroll-conservatively 101))
  ;; Eat's bundled terminfo is compiled by a newer ncurses than macOS ships,
  ;; so eat-truecolor/eat-256color are unreadable and zsh treats the terminal
  ;; as unknown (e.g. backspace prints a space).  Recompile with the system tic.
  (defvar my/eat-terminfo-directory
    (expand-file-name "eat-terminfo" user-emacs-directory))
  (defun my/eat-compile-terminfo ()
    "Compile eat.ti with the system tic when missing or out of date."
    (let ((source (expand-file-name "eat.ti"
                                    (file-name-directory (locate-library "eat"))))
          (target (expand-file-name "65/eat-truecolor" my/eat-terminfo-directory)))
      (when (and (file-exists-p source)
                 (executable-find "tic")
                 (file-newer-than-file-p source target))
        (make-directory my/eat-terminfo-directory t)
        (unless (zerop (call-process "tic" nil nil nil "-x" "-o"
                                     my/eat-terminfo-directory source))
          (message "eat: failed to compile terminfo from %s" source)))))
  :config
  (setq eat-term-scrollback-size (* 32 1024 1024))
  (when (eq system-type 'darwin)
    (my/eat-compile-terminfo)
    (setq eat-term-terminfo-directory my/eat-terminfo-directory))
  :bind
  ( :map eat-mode-map
    ("C-S-L" . eat-reset))
  :hook
  ((eat-mode . my/eat-mode-hook)))
