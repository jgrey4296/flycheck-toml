;;; flycheck-toml.el --- A Checker for toml files -*- lexical-binding: t; no-byte-compile: t; -*-
;; https://www.flycheck.org/en/latest/developer/developing.html#adding-a-checker
(require 'flycheck)

(flycheck-define-checker toml
  "A TOML checker using rusts toml-cli"
  :command ("toml" "get" source ".")
  :error-patterns (
                   (error line-start "toml: " (message) "at line" line ", column" column)
                   )
  :modes (toml-mode toml-ts-mode conf-toml-mode)
  :standard-input nil
  )

;;;###autoload
(defun flycheck-toml-setup ()
  "Setup Flycheck for Kotlin."
  (add-to-list 'flycheck-checkers 'toml)
  )

(provide 'flycheck-toml)
;;; flycheck-toml.el ends here
