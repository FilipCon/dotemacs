;;; -*- lexical-binding: t -*-
;;; Code:

;; make startup faster
(setq gc-cons-threshold most-positive-fixnum ; turn off gc
      gc-cons-percentage 0.6            ; increase heap portion for allocation
      native-comp-jit-compilation  nil  ; prevent runtime compilation
      package-enable-at-startup nil     ; don't auto-initialize!
      load-prefer-newer t            ; prioritize non-byte-compiled source files
      default-input-method nil)

(provide 'early-init)
;;; early-init.el ends here
