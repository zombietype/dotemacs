;;; init.el --- Init file for Zombietype's config.  -*- lexical-binding: nil; -*- 
;;; zombietype's config

;;; Commentary:
;;; Just delegates everything to config.org where we have a literate config set up.

;;; Code:
(org-babel-load-file
 (expand-file-name "config.org"
		   user-emacs-directory))

(provide 'init)
;;; init.el ends here
