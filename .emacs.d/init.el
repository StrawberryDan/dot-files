;; -*- lexical-binding: t; -*-


;; Add lisp folder to load path
(add-to-list 'load-path (locate-user-emacs-file "lisp"))


;;==========================================================
;; Setup package library
;;==========================================================
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
;; Allow package to upgrade built in packages too.
(setq package-install-upgrade-built-in t)
;; Initialise package library
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;;==========================================================
;; Setup custom file
;;
;; To store local customizations from customize commands.
;;==========================================================
(setq custom-file (locate-user-emacs-file "custom.el"))
(unless (file-exists-p custom-file)
  (make-empty-file custom-file))


;;==========================================================
;; Load modules
;;==========================================================
(load (locate-user-emacs-file "basic.el"))

(load (locate-user-emacs-file "bindings.el"))

(load (locate-user-emacs-file "nav.el"))

(load (locate-user-emacs-file "vc.el"))

(load (locate-user-emacs-file "prog.el"))

(load (locate-user-emacs-file "whitespace.el"))

(load (locate-user-emacs-file "completion.el"))

(load (locate-user-emacs-file "font-size.el"))

(load (locate-user-emacs-file "misc.el"))


;;==========================================================
;; Local File
;;==========================================================
(load (locate-user-emacs-file "local.el") t nil)


;;==========================================================
;; Load custom file
;;==========================================================
(load custom-file nil t)
