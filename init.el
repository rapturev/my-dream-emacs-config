;;; -*- lexical-binding: t; -*-


(defun my/reload-init-file ()
  (interactive)
  (load-file user-init-file))

(global-set-key (kbd "C-c r") 'my/reload-init-file)

; ++===========================================================++

(setq inhibit-startup-message t)

(scroll-bar-mode -1)        ; Disable visible scrollbar
(tool-bar-mode -1)          ; Disable the toolbar
(tooltip-mode -1)           ; Disable tooltips
(set-fringe-mode 10)        ; Give some breathing room


(menu-bar-mode -1)

(set-face-attribute 'default nil :font "Cascadia Code NF" :height 120)

(setq display-line-numbers-type 'relative)
(column-number-mode)
(global-display-line-numbers-mode t)

;; Initialize package sources
(require 'package)

(setq package-archives '(("melpa-snapshots" . "https://snapshots.melpa.org/packages/")                         
                         ("elpa" . "https://elpa.gnu.org/packages/")))

(electric-pair-mode 1)

; ++===========================================================++

(use-package evil
  :ensure t
  :init
  ;; Обязательно для корректной работы evil-collection
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  ;; Полезные настройки по умолчанию
  (setq evil-want-C-u-scroll t)
  (setq evil-undo-system 'undo-redo) ; для Emacs 28+
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (evil-collection-init))

; ++===========================================================++

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("ff24d14f5f7d355f47d53fd016565ed128bf3af30eb7ce8cae307ee4fe7f3fd0"
     "456697e914823ee45365b843c89fbc79191fdbaff471b29aad9dcbe0ee1d5641"
     "4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
     "4990532659bb6a285fee01ede3dfa1b1bdf302c5c3c8de9fad9b6bc63a9252f7"
     "dd4582661a1c6b865a33b89312c97a13a3885dc95992e2e5fc57456b4c545176"
     "b5fd9c7429d52190235f2383e47d340d7ff769f141cd8f9e7a4629a81abc6b19"
     "e4a702e262c3e3501dfe25091621fe12cd63c7845221687e36a79e17cf3a67e0"
     "a6920ee8b55c441ada9a19a44e9048be3bfb1338d06fc41bce3819ac22e4b5a1"
     "3061706fa92759264751c64950df09b285e3a2d3a9db771e99bcbb2f9b470037"
     "7de64ff2bb2f94d7679a7e9019e23c3bf1a6a04ba54341c36e7cf2d2e56e2bcc"
     "7c3d62a64bafb2cc95cd2de70f7e4446de85e40098ad314ba2291fc07501b70c"
     "26e644fb119d4f5e4b576bae0e37e949721cb43ca6d234c9318208bad2b77cf6"
     default))
 '(helm-minibuffer-history-key "M-p")
 '(package-selected-packages
   '(cider clojure-mode dashboard doom-modeline doom-themes eclipse-theme
	   evil evil-collection go-mode helm kotlin-mode
	   kotlin-ts-mode marginalia)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


(use-package doom-themes
  :ensure t)

(use-package eclipse-theme
  :ensure t)

(load-theme 'doom-Iosvkem)

; ++===========================================================++

(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :config
  ;; Customize the look and feel
  (setq doom-modeline-height 25     ; sets modeline height
        doom-modeline-bar-width 4   ; sets right bar width
        doom-modeline-persp-name t  ; displays perspective name
        doom-modeline-icon nil        ; enables/disables icons
        doom-modeline-major-mode-icon nil
        doom-modeline-minor-modes nil ; hide minor modes for cleanliness
		lsp-modeline-code-actions-enable nil
        doom-modeline-checker-simple-format t
        doom-modeline-vcs-max-length 12))

; ++===========================================================++

(use-package helm
  :ensure t
  :init
  ;; Change the default helm prefix key from "C-x c" to "C-c h" to avoid accidental exits
  (setq helm-command-prefix-key "C-c h")
  :bind (;; Core Helm replacements for built-in Emacs commands
         ("M-x" . helm-M-x)
         ("C-x C-f" . helm-find-files)
         ("C-x b" . helm-buffers-list)
         ("C-x r b" . helm-filtered-bookmarks)
         ("M-y" . helm-show-kill-ring)
         ;; Bind the custom Helm prefix to its command map
         ("C-c h" . helm-command-prefix))
  :config
  ;; Use fuzzy matching across major commands
  (setq helm-M-x-fuzzy-match t
        helm-buffers-fuzzy-matching t
        helm-recentf-fuzzy-match t
        helm-locallm-fuzzy-match t)

  ;; UI and Layout adjustments
  (setq helm-split-window-inside-p t          ; Open helm buffer inside current window
        helm-move-to-line-cycle-in-source t   ; Move back to top when reaching bottom
        helm-scroll-amount 8                  ; Scroll 8 lines other window using M-<next>/M-<prior>
        helm-ff-search-library-in-path t))     ; Search libraries in load-path

(helm-mode 1)

; ++===========================================================++

;; Enable rich annotations using the Marginalia package
(use-package marginalia
  :ensure t
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))

  ;; The :init section is always executed.
  :init

  ;; Marginalia must be activated in the :init section of use-package such that
  ;; the mode gets enabled right away. Note that this forces loading the
  ;; package.
  (marginalia-mode))

; ++===========================================================++

(use-package go-mode
 :ensure t
 :mode "\\.go\\'")

; ++===========================================================++

(use-package clojure-mode
 :ensure t
 :mode (("\\.clj\\'" . clojure-mode)
        ("\\.cljs\\'" . clojurescript-mode)
        ("\\.cljc\\'" . clojurec-mode)
        ("\\.edn\\'" . clojure-mode))
 :config)

(use-package cider
  :ensure t
  :defer t
  :init
  (add-hook 'clojure-mode-hook #'cider-mode)
  :config
  ;; --- REPL Behavior ---
  ;; Always wrap long lines in the REPL buffer
  (setq cider-repl-wrap-history t)
  (setq cider-repl-history-file (expand-file-name "cider-history" user-emacs-directory))
  
  ;; --- Quality of Life UX ---
  ;; Prevent the REPL buffer from popping up automatically on jack-in
  (setq cider-repl-pop-to-buffer-on-connect nil)
  ;; Jump directly to error logs when compilation fails
  (setq cider-show-error-buffer t)
  (setq cider-auto-select-error-buffer t)
  
  ;; --- Evaluation Output ---
  ;; Log evaluation results straight into the minibuffer instead of overlays if preferred
  (setq cider-overlays-use-font-lock t)
  
  ;; --- Documentation & Lookup ---
  ;; ElDoc provides inline function signatures at the bottom screen
  (add-hook 'cider-mode-hook #'eldoc-mode)
  ;; Help CIDER locate documentation symbols faster
  (setq cider-prompt-for-symbol nil)

  ;; --- Keybindings ---
  ;; Quick shortcut to jack-in without a project file
  (global-set-key (kbd "C-c C-x j j") 'cider-jack-in-clj))

; ++===========================================================++

(use-package kotlin-mode
  :ensure t)

(use-package kotlin-ts-mode
  :ensure t
  :mode ("\\.kt\\'" "\\.kts\\'")
  :hook (kotlin-ts-mode . eglot-ensure))

; ++===========================================================++

(use-package dashboard
  :ensure t
  :config
  ;; Enable startup hook to open the dashboard automatically
  (dashboard-setup-startup-hook)
  
  ;; Set the title and banner
  (setq dashboard-banner-logo-title "Welcome to Emacs")
  ;; Use the built-in Emacs logo banner (or choose 'official)
  (setq dashboard-startup-banner 'official)
  
  ;; Content configuration: choose widgets and item limits
  (setq dashboard-items '((recents  . 15)
                          (bookmarks . 5)
                          (projects . 5)
                          (agenda . 5)))
  
  ;; Project backend ('project-el is built-in, 'projectile is optional)
  (setq dashboard-projects-backend 'project-el)
  
  ;; UI Styling adjustments
  (setq dashboard-center-content t)
  (setq dashboard-show-shortcuts t))
