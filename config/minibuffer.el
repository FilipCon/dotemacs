;; -*- lexical-binding: t; -*-

;; minibuffer completion system
(use-package vertico
  :init
  (vertico-mode)
  :config
  ;; Loads the extension and makes the multiform settings take effect
  (vertico-multiform-mode 1)

  (defvar +vertico-transform-functions nil)

  (cl-defmethod vertico--format-candidate :around
    (cand prefix suffix index start &context ((not +vertico-transform-functions) null))
    (dolist (fun (ensure-list +vertico-transform-functions))
      (setq cand (funcall fun cand)))
    (cl-call-next-method cand prefix suffix index start))

  (defun +vertico-highlight-directory (file)
    "If FILE ends with a slash, highlight it as a directory."
    (if (string-suffix-p "/" file)
        (propertize file 'face 'marginalia-file-priv-dir) ; or face 'dired-directory
      file))

  (defun +vertico-highlight-enabled-mode (cmd)
    "Highlight CMD if it is the major mode or an enabled minor mode."
    (let ((sym (intern cmd)))
      (if (or (eq sym major-mode)
              (and (memq sym minor-mode-list)
                   (boundp sym)
                   (symbol-value sym)))
          (propertize cmd 'face 'font-lock-constant-face)
        cmd)))

  (add-to-list 'vertico-multiform-categories
               '(file
                 (+vertico-transform-functions . +vertico-highlight-directory)))
  (add-to-list 'vertico-multiform-commands
               '(execute-extended-command
                 reverse
                 (+vertico-transform-functions . +vertico-highlight-enabled-mode))))

;; completion style
(use-package orderless
  :init
  (setq completion-styles '(orderless partial-completion basic)
        completion-category-defaults nil
        orderless-component-separator "[ -]"
        completion-category-overrides '((file (styles . (partial-completion)))
                                        (eglot (styles . (orderless flex))))))

;; mini-buffer annotations
(use-package marginalia
  :config
  (marginalia-mode))

;; enhanced commands on mini-buffer
(use-package consult
  :bind (("M-C-s" . consult-line)))

;; mini-buffer actions
(use-package embark
  :bind ("C-," . embark-act))

;; Emacs minibuffer configurations.
(use-package emacs
  :custom
  (context-menu-mode t)
  (enable-recursive-minibuffers t)
  (read-extended-command-predicate #'command-completion-default-include-p)
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt)))
