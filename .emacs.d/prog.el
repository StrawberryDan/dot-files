;; -*- lexical-binding: t; -*-


(defun my/prog-mode-hook ()
  ;; Setup better scrolling
  (setq-local scroll-conservatively           5
              scroll-margin                   5
              hscroll-margin                  10
              hscroll-step                    0.33
              hscroll-margin                  8)
  ;; Enable line truncation
  (setq-local truncate-lines t)
  ;; Display line numbers
  (display-line-numbers-mode +1)
  ;; Enable auto pairing
  (electric-pair-local-mode +1)
  ;; Enable whitespace mode
  (whitespace-mode +1))
(add-hook 'prog-mode-hook #'my/prog-mode-hook)


(defun my/treesit-matcher-parameter-declaration (node parent bol)
  (and (equal (treesit-node-type node) "parameter_declaration")
       (treesit-parent-until node
                             (lambda (node) (or (equal (treesit-node-type node) "function_definition")
                                                (equal (treesit-node-type node) "function_declaration"))))))

(defun my/treesit-anchor-parameter-declaration (node parent bol)
  (treesit-node-start (my/treesit-matcher-parameter-declaration node parent bol)))

(defun my/treesit-c++-indent-override-rules ()
  (setopt treesit-simple-indent-override-rules
          '((c
             (my/treesit-matcher-parameter-declaration my/treesit-anchor-parameter-declaration c-ts-indent-offset))
            (cpp
             ((n-p-gp "declaration_list" "namespace_definition" nil) parent 0)
             ((n-p-gp "}" "declaration_list" "namespace_definition") parent 0)
             ((n-p-gp nil "declaration_list" "namespace_definition") grand-parent c-ts-indent-offset)

             (my/treesit-matcher-parameter-declaration my/treesit-anchor-parameter-declaration c-ts-indent-offset)

             ((n-p-gp "field_declaration_list" nil nil) parent 0)
             ((n-p-gp "access_specifier" "field_declaration_list" "class_specifier") grand-parent 0)
             ((n-p-gp "}" "field_declaration_list" nil) parent 0)
             ((n-p-gp nil "field_declaration_list" nil) grand-parent c-ts-indent-offset)
             ((n-p-gp nil "field_declaration_list" nil) grand-parent 0)))))

(use-package treesit
  :ensure nil
  :demand t
  :config
  ;; Setup support for cmake files
  (add-to-list 'auto-mode-alist
               '("CMakeLists\\.txt\\'" . cmake-ts-mode))

  (setopt treesit-language-source-alist
          '((cpp "https://github.com/tree-sitter/tree-sitter-cpp")
            (c   "https://github.com/tree-sitter/tree-sitter-c")))
  (dolist (map '((c-mode      . c-ts-mode)
                 (c++-mode    . c++-ts-mode)
                 (rust-mode   . rust-ts-mode)
                 (java-mode   . java-ts-mode)
                 (python-mode . python-ts-mode)
                 (cmake-mode  . cmake-ts-mode)))
    (add-to-list 'major-mode-remap-alist map))
  (setopt c-ts-indent-offset 4)
  (setopt c-ts-mode-indent-style 'bsd)
  :hook (c++-ts-mode . my/treesit-c++-indent-override-rules))


(use-package flymake
  :demand t
  :bind
  ( :map my/code-map
    ("d" . flymake-show-buffer-diagnostics)
    ("D" . flymake-show-project-diagnostics)))


(use-package eglot
  :preface
  (defun my/eglot-managed-mode-hook ()
    ;; No inlay hints by default
    (eglot-inlay-hints-mode -1))
  :ensure nil
  :demand t
  :config
  (setq eglot-events-buffer-config '(:size 0 :format full))
  (setq read-processs-output-max (* 4 1024 1024))
  ;; Setup language servers explicitly
  (setq eglot-server-programs '(((c-mode c++-mode c-ts-mode c++-ts-mode) .
                                 ("clangd"
                                  "--function-arg-placeholders=1"
                                  "--completion-style=detailed"
                                  "--header-insertion=iwyu"
                                  "--clang-tidy"))
                                ((java-mode java-ts-mode) .
                                 ("jdtls"))
                                ((python-mode python-ts-mode) .
                                 ("rass" "python"))))
  ;; Disable on type formatting
  (setq eglot-ignored-server-capabilities '(:documentOnTypeFormattingProvider))

  ;; Give the eglot hightlight symbol face a much more distinct look
  (custom-theme-set-faces 'user
                          '(eglot-highlight-symbol-face ((t . ( :foreground "#FF0000"
                                                                :background "#FFFFFF"
                                                                :inherit bold)))))
  ;; Put hierarchy modes in a side window
  (add-to-list 'display-buffer-alist
               '((derived-mode . eglot-hierarchy-mode)
                 . ((display-buffer-in-side-window)
                    . ((side . right)
                       (slot . 2)
                       (window-width . 75)
                       (preserve-size . (t . nil))))))
  :hook
  (( c-mode c-ts-mode
     c++-mode c++-ts-mode
     rust-mode rust-ts-mode
     python-mode python-ts-mode
     java-mode java-ts-mode )
   . eglot-ensure)
  (eglot-managed-mode . my/eglot-managed-mode-hook)
  :bind
  ( :map my/code-map
    ("a" . refactor) ;; Remains from when this was eglot-code-actions not refactor
    ("R" . refactor)
    ("r" . eglot-rename)
    ("c" . (lambda () (interactive) (eglot-show-call-hierarchy 'base)))
    ("C" . (lambda () (interactive) (eglot-show-call-hierarchy 'incoming)))
    ("t" . (lambda () (interactive) (eglot-show-type-hierarchy 'base)))
    ("T" . (lambda () (interactive) (eglot-show-type-hierarchy 'derived))))
  ( :map my/find-map
    ("i" . eglot-find-implementation)))


(use-package expreg
  :ensure t
  :bind
  ( :map my/mark-map
    ("e" . expreg-expand)
    ("E" . expreg-contract)
    :repeat-map my/mark-map-repeat
    ("e" . expreg-expand)
    ("E" . expreg-contract) ))


(use-package cov
  :ensure t
  :demand t)
