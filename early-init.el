;;; early-init.el --- Early init config for zombietype's emacs.   -*- lexical-binding: t; -*-

;;; Commentary:
;;; Zombie:Type's Early Init

;;; Code:

;; UI changes
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;; Turn off ~use-package~ since we prefer elpaca
(setq package-enable-at-startup nil)

;; Symlinks are to be treated as their files even when in version control
;; Use mostly for GNU Linux systems
(setq vc-follow-symlinks t)

;; Add default font
(push '(font . "FiraCode Nerd Font Mono-10")
      default-frame-alist)

;; Native compilation setup should move the compiled stuff into
;; data/var/eln-cache and out of the way.
(when (and (fboundp 'startup-redirect-eln-cache)
           (fboundp 'native-comp-available-p)
           (native-comp-available-p))
  (startup-redirect-eln-cache
   (convert-standard-filename
    (expand-file-name  "data/var/eln-cache/" user-emacs-directory))))

;; Since we use org based literate config, org loads before we init.
;; So this has to be set ahead of time.
(setq org-persist-directory (expand-file-name "data/var/org-persist" user-emacs-directory))

(provide 'early-init)
;;; early-init.el ends here
