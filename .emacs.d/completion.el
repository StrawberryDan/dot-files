;; -*- lexical-binding: t; -*-


;;==========================================================
;; Completion
;;==========================================================
(use-package orderless
  :ensure t
  :demand t
  :config
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil))


(use-package vertico
  :ensure t
  :demand t
  :config
  (vertico-mode 1))


(use-package marginalia
  :ensure t
  :config
  (marginalia-mode 1))


(use-package corfu
  :ensure t
  :preface
  (defun my/corfu-prog-mode-hook ()
    (corfu-mode +1)
    (corfu-popupinfo-mode +1))
  :config
  (setq corfu-auto t
        corfu-auto-delay 0.33
        corfu-auto-prefix 3
        corfu-auto-trigger ".>:")
  :hook
  ( (prog-mode . my/corfu-prog-mode-hook)
    (eval-expression-minibuffer-setup . my/corfu-prog-mode-hook) ))
