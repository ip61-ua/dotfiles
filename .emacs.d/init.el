;;; -*- lexical-binding: t -*-

;;;; * Autoupdate and enable third party packages from melpa
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))


;;;; * Emacs own thing
(setq read-process-output-max (* 1024 1024))
(setq gc-cons-threshold (* 200 1024 1024))


;;  '(custom-enabled-themes '(leuven-dark))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("7771c8496c10162220af0ca7b7e61459cb42d18c35ce272a63461c0fc1336015"
     "d12b1d9b0498280f60e5ec92e5ecec4b5db5370d05e787bc7cc49eae6fb07bc0"
     "4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1"
     "fffef514346b2a43900e1c7ea2bc7d84cbdd4aa66c1b51946aade4b8d343b55a"
     "19d62171e83f2d4d6f7c31fc0a6f437e8cec4543234f0548bad5d49be8e344cd"
     "4d5d11bfef87416d85673947e3ca3d3d5d985ad57b02a7bb2e32beaf785a100e"
     "70c88c01b0b5fde9ecf3bb23d542acba45bb4c5ae0c1330b965def2b6ce6fac3"
     "f1e8339b04aef8f145dd4782d03499d9d716fdc0361319411ac2efc603249326"
     "3613617b9953c22fe46ef2b593a2e5bc79ef3cc88770602e7e569bbd71de113b"
     "dd4582661a1c6b865a33b89312c97a13a3885dc95992e2e5fc57456b4c545176"
     "b7a09eb77a1e9b98cafba8ef1bd58871f91958538f6671b22976ea38c2580755"
     "d80952c58cf1b06d936b1392c38230b74ae1a2a6729594770762dc0779ac66b7"
     default))
 '(display-line-numbers-type 'relative)
 '(face-font-family-alternatives
   '(("Monospace Serif" "Courier 10 Pitch" "Consolas" "Courier Std"
      "FreeMono" "Nimbus Mono L" "courier" "fixed")
     ("courier" "CMU Typewriter Text" "fixed")
     ("Sans Serif" "helv" "helvetica" "arial" "fixed")
     ("helv" "helvetica" "Inter" "arial" "fixed")))
 '(package-selected-packages
   '(ace-window ada-mode add-node-modules-path auctex auto-dark consult
		corfu dape dashboard docker doom-modeline doom-themes
		dotenv-mode eglot-java emmet-mode exec-path-from-shell
		expand-region gitignore-templates golden-ratio ht
		json-mode ligature lv magit marginalia markdown-mode
		move-dup multiple-cursors nerd-icons-completion
		nerd-icons-corfu nerd-icons-dired nyan-mode orderless
		org-modern pdf-tools persp-mode plantuml-mode pug-mode
		pyvenv skeletor smartparens somafm spinner treemacs
		treemacs-nerd-icons vertico vterm window-divider
		yafolding yaml yaml-mode yasnippet-snippets yeetube
		zoom-window))
 '(safe-local-variable-values
   '((eval setenv "openout_any" "a")
     (eval setenv "PLANTUML_JAR" "/usr/share/java/plantuml.jar")
     (TeX-command-extra-options . "--shell-escape")
     (TeX-engine quote luatex)
     (eval progn (pp-buffer) (indent-buffer))
     (eval shell-command "plantuml -tpng *.puml") (tex-master . t)
     (eval shell-command "plantuml -tsvg *.puml")
     (eval add-hook 'TeX-before-compilation-hook
	   (lambda nil (shell-command "plantuml -tsvg *.puml")) nil t)))
 '(smtpmail-smtp-server "aitana.cpd.ua.es")
 '(smtpmail-smtp-service 25))


;;;; * Regional
(setq mi-region "es_ES.UTF-8")


;;;; * Wayland inherit enviromental variables from real terminal thing
(unless (package-installed-p 'exec-path-from-shell)
  (package-refresh-contents)
  (package-install 'exec-path-from-shell))

(when (memq window-system '(x pgtk ns))
  (exec-path-from-shell-initialize))


;;;; * Apparence
;;;; ** Theme and colors
(use-package doom-themes
  :ensure t
  :config
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t)
  (load-theme 'doom-tokyo-night t) 
  (doom-themes-visual-bell-config)
  (doom-themes-treemacs-config))

(require 'ansi-color)

(defun color-compilation-buffer ()
  (let ((inhibit-read-only t))
    (ansi-color-apply-on-region compilation-filter-start (point))))

(add-hook 'compilation-filter-hook 'color-compilation-buffer)
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)


;;;; ** Auto dark-light themes
(use-package auto-dark
  :ensure t
  :custom
  (auto-dark-themes '( ;; <- Configure theme here (https://melpa.org/#/doom-themes)
		      (doom-gruvbox)
		      (doom-gruvbox-light)))
  :config
  (auto-dark-mode t))


;;;; ** Minibuffer aesthetics
(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :custom
  (doom-modeline-height 35)
  (doom-modeline-bar-width 4)
  (doom-modeline-icon t)
  (doom-modeline-major-mode-icon t)
  (doom-modeline-major-mode-color-icon t)
  (doom-modeline-buffer-state-icon t)
  (doom-modeline-buffer-modification-icon t)
  (doom-modeline-time nil))


;;;; ** Startup screen
(use-package dashboard
  :ensure t
  :init
  (setq dashboard-display-icons-p t)     
  (setq dashboard-icon-type 'nerd-icons)
  (setq dashboard-set-heading-icons t)
  (setq dashboard-set-file-icons t)
  
  :config
  (dashboard-setup-startup-hook)
  (setq dashboard-items '((recents   . 4)
                          (projects  . 4)
                          ;;(bookmarks . 4)
			  ;;(agenda    . 4)
			  ;;(registers . 4)
			  ))
  
  (setq dashboard-banner-logo-title
	(string-join
	 (list "Добро пожаловать, гигачад! Сегодня "
	       (format-time-string "%A %e, %B."))))
  (setq dashboard-startup-banner 'official)
  (setq dashboard-center-content t)
  (setq dashboard-show-shortcuts t)
  (setq dashboard-set-heading-icons t)
  (setq dashboard-set-file-icons t)
  (setq dashboard-set-footer nil))

(setq inhibit-startup-screen t)


;;;; ** Fonts
;;;; *** Font and size
;(setq mi-font "Iosevka Nerd Font")
(setq mi-font "JetBrains Mono")
(setq mi-font-sans "Adwaita Sans")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Adwaita Mono         ;; GNOME / Inter	   ;;
;; Cascadia Code        ;; Microsoft		   ;;
;; Fira Code            ;; By tonsky		   ;;
;; SF Mono              ;; Apple (no liga support) ;;
;; JetBrains Mono       ;; JetBrains		   ;;
;; TerminalVector       ;; Windows 7/BIOS          ;;
;; IBM Plex Mono        ;; IBM                     ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(when (find-font (font-spec :name mi-font))
  (set-face-attribute 'default nil :font mi-font :height 100)
  (set-face-attribute 'fixed-pitch nil :font mi-font :height 100))

(when (find-font (font-spec :name mi-font-sans))
  (set-face-attribute 'variable-pitch nil :family mi-font-sans :height 100))

;;;; *** Ligatures
(use-package ligature
  :load-path "path-to-ligature-repo"
  :config
  (ligature-set-ligatures 't '("www"))
  (ligature-set-ligatures 'eww-mode '("ff" "fi" "ffi"))
  (ligature-set-ligatures 'prog-mode
                        '(;; == === ==== => =| =>>=>=|=>==>> ==< =/=//=// =~
                          ;; =:= =!=
                          ("=" (rx (+ (or ">" "<" "|" "/" "~" ":" "!" "="))))
                          ;; ;; ;;;
                          (";" (rx (+ ";")))
                          ;; && &&&
                          ("&" (rx (+ "&")))
                          ;; !! !!! !. !: !!. != !== !~
                          ("!" (rx (+ (or "=" "!" "\." ":" "~"))))
                          ;; ?? ??? ?:  ?=  ?.
                          ("?" (rx (or ":" "=" "\." (+ "?"))))
                          ;; %% %%%
                          ("%" (rx (+ "%")))
                          ;; |> ||> |||> ||||> |] |} || ||| |-> ||-||
                          ;; |->>-||-<<-| |- |== ||=||
                          ;; |==>>==<<==<=>==//==/=!==:===>
                          ("|" (rx (+ (or ">" "<" "|" "/" ":" "!" "}" "\]" "-" "=" ))))
                          ;; \\ \\\ \/
                          ("\\" (rx (or "/" (+ "\\"))))
                          ;; ++ +++ ++++ +>
                          ("+" (rx (or ">" (+ "+"))))
                          ;; :: ::: :::: :> :< := :// ::=
                          (":" (rx (or ">" "<" "=" "//" ":=" (+ ":"))))
                          ;; // /// //// /\ /* /> /===:===!=//===>>==>==/
                          ("/" (rx (+ (or ">"  "<" "|" "/" "\\" "\*" ":" "!" "="))))
                          ;; .. ... .... .= .- .? ..= ..<
                          ("\." (rx (or "=" "-" "\?" "\.=" "\.<" (+ "\."))))
                          ;; -- --- ---- -~ -> ->> -| -|->-->>->--<<-|
                          ("-" (rx (+ (or ">" "<" "|" "~" "-"))))
                          ;; *> */ *)  ** *** ****
                          ("*" (rx (or ">" "/" ")" (+ "*"))))
                          ;; www wwww
                          ("w" (rx (+ "w")))
                          ;; <> <!-- <|> <: <~ <~> <~~ <+ <* <$ </  <+> <*>
                          ;; <$> </> <|  <||  <||| <|||| <- <-| <-<<-|-> <->>
                          ;; <<-> <= <=> <<==<<==>=|=>==/==//=!==:=>
                          ;; << <<< <<<<
                          ("<" (rx (+ (or "\+" "\*" "\$" "<" ">" ":" "~" "!" "-" "/" "|" "="))))
                          ;; >: >- >>- >--|-> >>-|-> >= >== >>== >=|=:=>>
                          ;; >> >>> >>>>
                          (">" (rx (+ (or ">" "<" "|" "/" ":" "=" "-"))))
                          ;; #: #= #! #( #? #[ #{ #_ #_( ## ### #####
                          ("#" (rx (or ":" "=" "!" "(" "\?" "\[" "{" "_(" "_" (+ "#"))))
                          ;; ~~ ~~~ ~=  ~-  ~@ ~> ~~>
                          ("~" (rx (or ">" "=" "-" "@" "~>" (+ "~"))))
                          ;; __ ___ ____ _|_ __|____|_
                          ("_" (rx (+ (or "_" "|"))))
                          ;; Fira code: 0xFF 0x12
                          ("0" (rx (and "x" (+ (in "A-F" "a-f" "0-9")))))
                          ;; Fira code:
                          "Fl"  "Tl"  "fi"  "fj"  "fl"  "ft"
                          ;; The few not covered by the regexps.
                          "{|"  "[|"  "]#"  "(*"  "}#"  "$>"  "^="
                          "<---" "<--"  "<<-" "<-" "->" "-->" "--->" "<->" "<-->" "<--->" "<---->" "<!--"
                          "<==" "<===" "<=" "=>" "=>>" "==>" "===>" ">=" "<=>" "<==>" "<===>" "<====>" "<!---"
                          "<~~" "<~" "~>" "~~>" "::" ":::" "==" "!=" "===" "!=="
                          ":=" ":-" ":+" "<*" "<*>" "*>" "<|" "<|>" "|>" "+:" "-:" "=:" "<******>" "++" "+++"
			  "--" "---" "==" "===" "!=" "!==" "=!="
                          "=:=" "=/=" "<=" ">=" "&&" "&&&" "&=" "++" "+++" "***" ";;" "!!"
                          "??" "???" "?:" "?." "?=" "<:" ":<" ":>" ">:" "<:<" "<>" "<<<" ">>>"
                          "<<" ">>" "||" "-|" "_|_" "|-" "||-" "|=" "||=" "##" "###" "####"
                          "#{" "#[" "]#" "#(" "#?" "#_" "#_(" "#:" "#!" "#=" "^=" "<$>" "<$"
                          "$>" "<+>" "<+" "+>" "<*>" "<*" "*>" "</" "</>" "/>" "<!--" "<#--"
                          "-->" "->" "->>" "<<-" "<-" "<=<" "=<<" "<<=" "<==" "<=>" "<==>"
                          "==>" "=>" "=>>" ">=>" ">>=" ">>-" ">-" "-<" "-<<" ">->" "<-<" "<-|"
                          "<=|" "|=>" "|->" "<->" "<~~" "<~" "<~>" "~~" "~~>" "~>" "~-" "-~"
                          "~@" "[||]" "|]" "[|" "|}" "{|" "[<" ">]" "|>" "<|" "||>" "<||"
                          "|||>" "<|||" "<|>" "..." ".." ".=" "..<" ".?" "::" ":::" ":=" "::="
                          ":?" ":?>" "//" "///" "/*" "*/" "/=" "//=" "/==" "@_" "__" "???"
                          "<:<" ";;;" ))
  (global-ligature-mode t))


;;;; *** Cursor
(setq-default cursor-type 'bar)

;;;; *** Icons
(use-package nerd-icons
  :ensure t
  :config
  (unless (member "Symbols Nerd Font Mono" (font-family-list))
    (nerd-icons-install-fonts t)))

(use-package nerd-icons-corfu
  :ensure t
  :after corfu
  :init
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (nerd-icons-completion-mode 1))

(use-package nerd-icons-dired
  :ensure t
  :hook (dired-mode . nerd-icons-dired-mode))


;;;; ** User Interface
(add-to-list 'default-frame-alist '(internal-border-width . 10)) ;; Inner margin
;;(fido-mode 1) ;; Autocompletion for minibuffer
(scroll-bar-mode -1) ;; Remove scrollbars
(column-number-mode) ;; Relative numbers on column
(tool-bar-mode -1) ;; Hide GTK menu
(menu-bar-mode -1)
(global-display-line-numbers-mode)
(setq compilation-scroll-output t)
(defalias 'yes-or-no-p 'y-or-n-p)


;;;; * Temporal files (cache, backups)
(defvar mi-temporal-backup-dir (expand-file-name "backups/" user-emacs-directory))
(defvar mi-temporal-auto-save-dir (expand-file-name "auto-saves/" user-emacs-directory))
(defvar mi-temporal-cache-dir (expand-file-name "cache/" user-emacs-directory))

(unless (file-exists-p mi-temporal-backup-dir)
  (make-directory mi-temporal-backup-dir t))

(unless (file-exists-p mi-temporal-auto-save-dir)
  (make-directory mi-temporal-auto-save-dir t))

(unless (file-exists-p mi-temporal-cache-dir)
  (make-directory mi-temporal-cache-dir t))

(setq backup-directory-alist `(("." . ,mi-temporal-backup-dir)))
(setq auto-save-file-name-transforms `((".*" ,mi-temporal-auto-save-dir t)))

(setq make-backup-files t)
(setq create-lockfiles nil)
(setq backup-by-copying t)
(setq delete-old-versions t)
(setq kept-new-versions 6)
(setq kept-old-versions 2)
(setq version-control t)


;;;; * Session Management (Workspaces)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; (use-package persp-mode							 ;;
;;   :ensure t									 ;;
;;   :init									 ;;
;;   (setq persp-keymap-prefix (kbd "C-c S")) 					 ;;
;;   :config									 ;;
;;   (setq persp-save-dir (expand-file-name "workspaces/" mi-temporal-cache-dir) ;;
;;         persp-auto-save-fname "autosave"					 ;;
;;         persp-auto-save-opt 1          ;; Do not ask for saving latest	 ;;
;;         persp-nil-name "Dashboard"     ;; Initial session			 ;;
;;         persp-set-placement-from-window-asignment t)				 ;;
;; 										 ;;
;;   (unless (file-exists-p persp-save-dir)					 ;;
;;     (make-directory persp-save-dir t))					 ;;
;; 										 ;;
;;   (persp-mode 1)								 ;;
;; 										 ;;
;;   (with-eval-after-load 'consult						 ;;
;;     (with-eval-after-load 'persp-mode					 ;;
;;       (setq persp-add-buffer-on-after-change-major-mode t)			 ;;
;;       (add-to-list 'consult-buffer-filter "\\`\\*persp-"))))			 ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;;;; * Agenda TODOs Org
;; Auto-create org directory and essential files if they don't exist
(let ((org-dir (expand-file-name "~/org")))
  (unless (file-exists-p org-dir)
    (make-directory org-dir t)
    (message "Created org directory: %s" org-dir))
  ;; Create inbox.org if missing
  (let ((inbox-file (expand-file-name "inbox.org" org-dir)))
    (unless (file-exists-p inbox-file)
      (write-region "" nil inbox-file)
      (message "Created %s" inbox-file)))
  ;; Create proyects.org if missing
  (let ((proyectos-file (expand-file-name "proyects.org" org-dir)))
    (unless (file-exists-p proyectos-file)
      (write-region "" nil proyectos-file)
      (message "Created %s" proyectos-file))))

(use-package org
  :ensure t
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture))
  :config
  (setq org-directory "~/org")
  (setq org-agenda-files '("~/org/proyects.org" "~/org/inbox.org")))

(use-package org-modern
  :ensure t
  :hook (org-mode . org-modern-mode)
  :hook (org-agenda-finalize . org-modern-agenda))


;;;; * Project Scaffolding
(use-package skeletor
  :ensure t
  :config
  (setq skeletor-user-directory "~/.emacs.d/skeletons")
  (setq-default skeletor-license nil)
  (skeletor-define-template "cpp-make-gtest-eglot" :title "C++ (Make + GTest + Eglot)")
  (skeletor-define-template "java-complete" :title "Java Complete Learning Stack (Selenium, DbUnit, JaCoCo)")
  )


;;;; * General window and editor agnostics settings 
;;;; ** Language Check Ortografia
(use-package flyspell
  :ensure nil
  ;:hook (;(text-mode . flyspell-mode)
         ;(prog-mode . flyspell-prog-mode))
  :config
  (setq ispell-program-name "hunspell")
  (setq ispell-dictionary "es_ES")
  (setq ispell-really-hunspell t)
  (setq ispell-async-processp t)
  
  (keymap-global-set "C-c f" #'ispell-word))


;;;; ** Minibuffer ++
(use-package vertico
  :ensure t
  :init
  (vertico-mode 1))

(use-package vertico-directory
  :after vertico
  :ensure nil
  :bind (:map vertico-map
              ("RET" . vertico-directory-enter)
              ("DEL" . vertico-directory-delete-char)
              ("M-DEL" . vertico-directory-delete-word))
  :hook (rfn-eshadow-update-overlay . vertico-directory-tidy))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))


;;;; ** Search Find Alfredo Query Consult
(use-package consult
  :ensure t
  :bind (
         ("C-s"   . consult-line)       ;; Find in file
         ("M-g i" . consult-imenu)      ;; Symbols code navigator
         ("M-g g" . consult-goto-line)  ;; Goto line preview
         ("M-g m" . consult-mark)       ;; Edited line history
         ("C-x b" . consult-buffer)     ;; Buffer changer         
         ("M-y"   . consult-yank-pop)   ;; Clipboard visuals
         ("M-g e" . consult-flymake)))  ;; Show errors/warnings


;;;; ** Save cmd and search history
(use-package savehist
  :ensure nil
  :init
  (savehist-mode))


;;;; ** General spacing
(setq-default c-basic-offset 2)


;;;; ** Window navigation
(windmove-default-keybindings) ;; Enable using S-<arrow> to move between windows 
(global-set-key (kbd "S-M-<left>")  'windmove-swap-states-left)
(global-set-key (kbd "S-M-<right>") 'windmove-swap-states-right)
(global-set-key (kbd "S-M-<up>")    'windmove-swap-states-up)
(global-set-key (kbd "S-M-<down>")  'windmove-swap-states-down)


;;;; ** Buffer layout
(use-package winner
  :ensure nil
  :init (winner-mode 1)
  :bind (("C-c <left>"  . winner-undo)   
         ("C-c <right>" . winner-redo))) 

(use-package zoom-window
  :ensure t
  :bind ("C-x 1" . zoom-window-zoom)
  :config
  (setq zoom-window-mode-line-color "#2d4f6c") 
  (setq zoom-window-use-ido nil))

(global-set-key (kbd "C-x c") 'balance-windows)

(use-package golden-ratio
  :ensure t
  :config
  (add-to-list 'golden-ratio-extra-commands 'windmove-left)
  (add-to-list 'golden-ratio-extra-commands 'windmove-right)
  (add-to-list 'golden-ratio-extra-commands 'windmove-up)
  (add-to-list 'golden-ratio-extra-commands 'windmove-down)
  (add-to-list 'golden-ratio-extra-commands 'ace-window)
  (setq golden-ratio-exclude-modes '(ediff-mode "")))


;;;; *** Window Buffer Border Dividers
;(setq window-divider-default-places 't
;      window-divider-default-bottom-width 1
;      window-divider-default-right-width 1)
;(window-divider-mode 0)


;;;; ** Clock modelines
(setq display-time-default-load-average nil)
(setq display-time-string-forms '(""))
(display-time-mode 1)


;;;; ** Treeview sidebar
(use-package treemacs
  :ensure t
  :defer t
  :bind
  (("C-c t t"     . treemacs)
   ("C-c t f"     . treemacs-find-file)
   ("C-c t B"     . treemacs-bookmark)
   ("C-c t s"     . treemacs-select-window))
  :hook
  (treemacs-mode . (lambda ()
                     (display-line-numbers-mode -1)))
  :config
  (setq treemacs-width                         30
        treemacs-indentation                   2
        treemacs-is-never-other-window         nil
        treemacs-silent-filewatch              t
        treemacs-silent-refresh                t
        treemacs-show-hidden-files             t
        treemacs-sorting                       'alphabetic-case-insensitive-asc
        treemacs-follow-after-init             t
        treemacs-persist-file                  (expand-file-name "treemacs-persist" mi-temporal-cache-dir)
        treemacs-litter-directories            '("/node_modules" "/.venv" "/.cache" "/target" "/build" "/.bin" )
        treemacs-user-mode-line-format         '("  " (:eval (propertize (let ((system-time-locale mi-region))
									   (format-time-string "%a, %d %b %H:%M")) 
									 'face 'mode-line-buffer-id))))
  (treemacs-follow-mode t)
  (treemacs-project-follow-mode t)
  (treemacs-filewatch-mode t)
  (treemacs-fringe-indicator-mode 'always)
  (treemacs-hide-gitignored-files-mode t)
  (pcase (cons (not (null (executable-find "git")))
               (not (null (executable-find "python3"))))
    (`(t . t)
     (treemacs-git-mode 'deferred))
    (`(t . _)
     (treemacs-git-mode 'simple))))

(use-package treemacs-nerd-icons
  :ensure t
  :after (treemacs nerd-icons)
  :config
  (treemacs-load-theme "nerd-icons"))


;;;; ** Multicursors 
(use-package multiple-cursors
  :ensure t
  :bind (
	 ("C->"   . mc/mark-next-like-this)
	 ("C-<"   . mc/mark-previous-like-this)
	 ("C-c a" . mc/mark-all-like-this)
	 ("C-."   . mc/skip-to-next-like-this)
	 ("C-,"   . mc/skip-to-previous-like-this)
	 ("C-c l" . mc/edit-lines)))


;;;; ** Snippets
(use-package yasnippet
  :ensure t
  :config
  (yas-global-mode 1))

(use-package yasnippet-snippets
  :ensure t)


;;;; ** Expand region selection
(use-package expand-region
  :ensure t
  :bind ("C-=" . er/expand-region))


;;;; ** Move lines easy duplicates 
(use-package move-dup
  :ensure t
  :bind (("M-<up>"   . move-dup-move-lines-up)
         ("M-<down>" . move-dup-move-lines-down)
         ("C-M-y"    . move-dup-duplicate-up)))


;;;; ** Jumping between buffers
;; (no es compatible con golden-ratio del todo)
(use-package ace-window
  :ensure t
  :bind ("M-o" . ace-window)
  :config
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
  (setq aw-scope 'frame))


;;;; ** Documentation
(use-package eldoc
  :init
  (global-eldoc-mode)
  :config
  (setq eldoc-echo-area-use-multiline-p nil) 
  (setq eldoc-documentation-strategy 'eldoc-documentation-compose-eagerly))


;;;; ** Convient shortcuts
(global-set-key (kbd "C-c s") 'shell)
(global-set-key (kbd "<f5>") 'recompile)
(global-set-key (kbd "C-c SPC") 'completion-at-point)
;; (global-set-key (kbd "C-c y") 'duplicate-line)
(global-set-key (kbd "C-S-o") 'find-file-at-point)
;; (global-set-key (kbd "C-S-d") 'duplicate-line


;;;; *** Copy cursor position like file:line:column
(defun mi/copy-cursor-rel-position ()
  (interactive)
  (if-let ((file-name (buffer-file-name)))
      (let* ((proj (project-current))
             (root (if proj (project-root proj) default-directory))
             (rel-file (file-relative-name file-name root))
             (line (line-number-at-pos))
             (col (1+ (current-column)))
             (result (format "%s:%d:%d" rel-file line col)))
        (kill-new result)
        (message "%s" result))
    (message "Buffer is not associated with a file")))

(global-set-key (kbd "C-c P") 'mi/copy-cursor-rel-position)


;;;; *** Auto renamer buffers
(defun mi/rename-current-buffer-file ()
  (interactive)
  (let ((name (buffer-name))
        (filename (buffer-file-name)))
    (if (not (and filename (file-exists-p filename)))
        (error "Buffer '%s' is not a file!" name)
      (let ((new-name (read-file-name "Rename current buffer: " filename filename)))
        (if (get-buffer new-name)
            (error "Buffer '%s' already exists!" new-name)
          (when (buffer-modified-p)
            (save-buffer))
          (rename-file filename new-name 1)
          (set-visited-file-name new-name)
          (set-buffer-modified-p nil)
          (message "Buffer '%s' renamed to '%s' succesfully" 
                   (file-name-nondirectory filename) 
                   (file-name-nondirectory new-name)))))))

(global-set-key (kbd "C-c R") #'mi/rename-current-buffer-file)


;;;; ** Cheat sheet
(use-package which-key
  :ensure t
  :init (which-key-mode)
  :config
  (setq which-key-idle-delay 1.5)
  (setq which-key-side-window-location 'bottom
        which-key-sort-order 'which-key-key-order-alpha
        which-key-add-column-padding 1))


;;;; ** Autoclosing pairs and smart manager
(use-package smartparens
  :ensure t
  :hook ((prog-mode text-mode) . smartparens-mode)
  :config
  (require 'smartparens-config))


;;;; * SVN
;;;; ** Git
(use-package magit
  :ensure t
  :bind ("C-x g" . magit-status))

(use-package gitignore-templates
  :ensure t)


;;;; * Services
;;;; ** Containers
;;;; *** Docker
(use-package docker
  :ensure t
  :bind ("C-c d" . docker))


;;;; ** Music Vídeo Media Multimedia
;;;; *** Radio somafm
(use-package somafm
  :ensure t
  :config
  (setq somafm-player-command "mpv"
        somafm-player-parameters '("--no-video")
	somafm-display-in-modeline nil)
  
  :bind ("C-c Y s" . somafm-by-completion)
        ("C-c Y f" . somafm-add-current-song-to-favorites)
        ("C-c Y c" . somafm-current-song)
        ("C-c Y p" . somafm--stop))


;;;; *** YouTube (Yeetube)
(defun mi-yeetube-loop-infinite-video ()
  "Toggle Infinite loop mpv."
  (interactive)
  (yeetube-mpv-send-keypress "L")
  (message "yeetube: toggle loop"))

(defun mi-yeetube-quit-video ()
  "Quits mpv."
  (interactive)
  (yeetube-mpv-send-keypress "q")
  (message "yeetube: quit"))

(use-package yeetube
  :ensure t
  :init (define-prefix-command 'mi/yeetube-map)
  :bind (("C-c y" . 'mi/yeetube-map)
          :map mi/yeetube-map
          ("s" . 'yeetube-search)
          ("b" . 'yeetube-play-saved-video)
          ("d" . 'yeetube-download-videos)
          ("p" . 'yeetube-mpv-toggle-pause)
          ("v" . 'yeetube-mpv-toggle-video)
          ;; ("V" . 'yeetube-mpv-no-video) ;; don't do that, prees `o n' once!
          ("q" . 'mi-yeetube-quit-video)
          ("k" . 'yeetube-remove-saved-video)
          ("r" . 'yeetube-replay)
	  ("L" . 'mi-yeetube-loop-infinite-video)))


;;;; * Debugger
;;;; ** gdb
(setq gdb-many-windows t)


;;;; ** Dape (Debugger adapter)
(use-package dape
  :ensure t
  :bind (("M-p d" . dape)
         ("M-p q" . dape-quit)
         ("M-p r" . dape-restart)
         ("M-p b" . dape-breakpoint-toggle)
         ("M-p c" . dape-continue)
         ("M-p n" . dape-next)
         ("M-p s" . dape-step-in)
         ("M-p o" . dape-step-out)
         ("M-p e" . dape-evaluate-expression)
         ("<f7>"  . dape-step-in)
         ("<f8>"  . dape-continue)
         ("<f9>"  . dape-next))
  
  :config
  (setq dape-inlay-hints t
        dape-inline-variables t
        dape-buffer-window-arrangement 'left)
  
  (add-hook 'dape-on-start-hooks 'dape-info)
  (add-hook 'dape-on-quit-hooks 'dape-info-buffer-cleanup)

  (add-to-list 'dape-configs
               `(gdb++
                 modes (c-mode c++-mode)
                 command "gdb"
                 command-args ("-i=dap")
                 :request "launch"
                 :type "executable"
                 :gdb-args ("-i=dap")
                 :program (lambda ()
                            (read-file-name "Debug executable: "
                                            default-directory)))))

;;;; * Custom time macros
(defun mi-time-ins-now ()
  "Inserts date with time like `03/24/26 06:05`"
  (interactive)
  (insert (format-time-string "%D %H:%M")))

(defun mi-time-ins-today ()
  "Inserts date like `martes, marzo 24 2026`"
  (interactive)
  (insert (format-time-string "%A, %B %e %Y")))

(defun mi-time-ins-hoy ()
  "Inserts date in Spanish format like `24/03/2026`"
  (interactive)
  (insert (format-time-string "%d/%m/%Y")))


;;;; * Completion
(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-quit-no-match 'separator)
  (corfu-cycle t)
  (corfu-auto-prefix 2)
  (corfu-auto-delay 0.2)
  :init
  (global-corfu-mode)
  :config
  (setq tab-always-indent 'complete)
  (setq completion-show-inline-help nil)
  (add-to-list 'display-buffer-alist
               '("\\*Completions\\*"
                 (display-buffer-no-window)
                 (allow-no-window . t))))
  
(use-package corfu-popupinfo
  :ensure nil
  :after corfu
  :hook (corfu-mode . corfu-popupinfo-mode)
  :custom
  (corfu-popupinfo-delay 0.5))


;;;; * Folding code collapse
(unless (package-installed-p 'yafolding)
  (package-refresh-contents)
  (package-install 'yafolding))

(add-hook 'prog-mode-hook #'yafolding-mode)


;;;; * Terminals Console
(add-hook 'shell-mode-hook (lambda () (corfu-mode -1)))
(add-hook 'eshell-mode-hook (lambda () (corfu-mode -1)))

(use-package vterm
  :ensure t
  :config
  (add-hook 'vterm-mode-hook (lambda ()
                               (setq-local corfu-mode nil)
                               (setq-local cursor-type 'bar)))
  (setq vterm-max-scrollback 10000))


;;;; * Languges
;;;; ** Enviroment files (.env)
(use-package dotenv-mode
  :ensure t
  :mode ("\\.env\\..*\\'" . dotenv-mode)
  :mode ("\\.env\\'" . dotenv-mode))


;;;; ** YAML
(use-package yaml-mode
  :ensure t
  :mode ("\\.ya?ml\\'" . yaml-mode))


;;;; ** Rust
(add-to-list 'auto-mode-alist '("\\.rs\\'" . rust-ts-mode))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; ;;;; ** KDL					  ;;
;; (use-package kdl-mode ;; cargo install kdl-lsp ;;
;;   :ensure t					  ;;
;;   :mode "\\.kdl\\'")				  ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;; ** JSON
(use-package json-mode
  :ensure t
  :hook (json-mode . eglot-ensure))


;;;; ** PlantUML
(use-package plantuml-mode
  :ensure t
  :mode ("\\.puml\\'" . plantuml-mode)
  :mode ("\\.plantuml\\'" . plantuml-mode)
  :mode ("\\.iuml\\'" . plantuml-mode)
  :config

  ;; using local package ('executable), to use server ('server)
  (setq plantuml-default-exec-mode 'executable)
  (setq plantuml-indent-level 2))


;;;; ** Markdown
(use-package markdown-mode
  :ensure t
  :mode ("README\\.md\\'" . gfm-mode) ;; enable github style readme here
  :init
  (setq markdown-command "markdown")
  :config
  (setq markdown-fontify-code-blocks-natively t)
  (setq markdown-header-scaling t)
  (add-hook 'markdown-mode-hook 'visual-line-mode))


;;;; ** Python
(use-package pyvenv
  :ensure t
  :config
  (setq pyvenv-mode-line-indicator '(pyvenv-virtual-env-name ("[venv:" pyvenv-virtual-env-name "] ")))
  (pyvenv-mode 1))

(use-package python
  :ensure nil
  :mode ("\\.py\\'" . python-mode)
  :interpreter ("python3" . python-mode)
  :config
  (setq python-shell-interpreter "python3"))


;;;; ** Latex (tex latex lualatex pdftex *tex xelatex)
(use-package tex
  :ensure auctex
  :mode ("\\.tex\\'" . LaTeX-mode)
  :config
  (setq TeX-auto-save t)
  (setq TeX-parse-self t)
  (setq-default TeX-engine 'luatex)  
  (setq-default TeX-master "main.tex")  
  (setq-default TeX-command-extra-options "--shell-escape")
  
  (setq TeX-PDF-mode t)

  (setq TeX-view-program-selection '((output-pdf "PDF Tools")))
  (setq TeX-source-correlate-start-server t)
  (setq TeX-open-quote "\"")
  (setq TeX-close-quote "\"")
  (setq reftex-plug-into-AUCTeX t)
  
  (add-hook 'LaTeX-mode-hook 'LaTeX-math-mode)
  (add-hook 'LaTeX-mode-hook 'TeX-source-correlate-mode)
  (add-hook 'LaTeX-mode-hook 'turn-on-reftex)
  (add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer))


;;;; ** PDF-Tools pdf viwer
(use-package pdf-tools
  :ensure t
  :magic ("%PDF" . pdf-view-mode)
  :config
  (pdf-tools-install)
  (setq-default pdf-view-display-size 'fit-page) 
  (define-key pdf-view-mode-map (kbd "g") 'pdf-view-revert-buffer) 
  (setq pdf-view-use-scaling t
        pdf-view-use-imagemagick nil)
  (add-hook 'pdf-view-mode-hook (lambda () (display-line-numbers-mode -1))))


;;;; ** Java
(use-package eglot-java
  :ensure t
  :hook ((java-mode . eglot-java-mode)
         (java-ts-mode . eglot-java-mode))
  :config
  (setq eglot-java-eclipse-jdt-args
        `("-XX:+UseParallelGC"
          "-XX:GCTimeRatio=4"
          "-XX:AdaptiveSizePolicyWeight=90"
          "-Dsun.zip.disableMemoryMapping=true"
          "-Xmx4G"
          "-Xms1G"
          ;; ,(concat "-javaagent:" (expand-file-name "~/.emacs.d/.cache/lombok.jar"))
          )))


;;;; *** Java style format
(defun mi-format-java-simple ()
  "Ajusta los espacios y tabulaciones nativas que leerá Eglot."
  (setq-local tab-width 4)
  (setq-local c-basic-offset 4)
  (setq-local indent-tabs-mode nil))

(add-hook 'java-mode-hook 'mi-format-java-simple)
(add-hook 'java-ts-mode-hook 'mi-format-java-simple)


;;;; * Maven multi-module & Project integration
(with-eval-after-load 'project
  (remove-hook 'project-find-functions #'project-try-vc)

  (defun mi-project-find-by-marker (dir)
    (let ((root (or (locate-dominating-file dir ".project")
                    ;; (locate-dominating-file dir "pom.xml")
		    (locate-dominating-file dir (lambda (d)
                                                  (directory-files d nil "\\.gpr\\'" t))))))
      (when root
        (cons 'transient root))))

  (add-hook 'project-find-functions #'mi-project-find-by-marker)
  (add-to-list 'vc-directory-exclusion-list "target")
  (add-to-list 'vc-directory-exclusion-list "build")
  (add-to-list 'vc-directory-exclusion-list ".bin"))


;;;; * Web
;; This requieres run npm install -g vscode-langservers-extracted typescript typescript-language-server
;;;; ** Web eglotters
(add-hook 'mhtml-mode-hook 'eglot-ensure)
(add-hook 'css-mode-hook 'eglot-ensure)
(add-hook 'js-mode-hook 'eglot-ensure)


;;;; ** Emmet
(use-package emmet-mode
  :ensure t
  :hook ((mhtml-mode . emmet-mode)
         (css-mode . emmet-mode))
  :config
  (setq emmet-move-cursor-between-quotes t))


;;;; ** React + Typescript
(add-to-list 'auto-mode-alist '("\\.ts\\'" . typescript-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))
(add-to-list 'auto-mode-alist '("\\.jsx\\'" . tsx-ts-mode))


;;;; ** Pug.js
(use-package pug-mode
  :ensure t
  :mode "\\.pug\\'")


;;;; ** Node.js 
(use-package add-node-modules-path
  :ensure t
  :hook ((js-mode js-ts-mode typescript-ts-mode tsx-ts-mode) . add-node-modules-path))


;;;; ** Ada
(use-package ada-mode
  :ensure t
  :mode ("\\.ad[sb]\\'" . ada-mode)
  :mode ("\\.gpr\\'" . ada-mode)
  :hook (ada-mode . eglot-ensure)
  :bind (:map ada-mode-map
              ("C-c C-c" . nil))
  :init
  (setq ada-xref-backend 'eglot)
  (setq-default ada-face-backend 'none)
  (setq-default ada-indent-backend 'none)
  :config
  (with-eval-after-load 'wisi
    (remove-hook 'project-find-functions #'wisi-prj-find-dominating-cached)
    (remove-hook 'project-find-functions #'wisi-prj-find-dominating-cached)
    (setq wisi-auto-parse-frame nil))
  (with-eval-after-load 'project
    (remove-hook 'project-find-functions #'wisi-prj-find-dominating-cached))

  (add-hook 'ada-mode-hook
            (lambda ()
	      (setq-local indent-tabs-mode nil)
	      (setq-local indent-line-function 'indent-relative)
	      (setq-local ada-indent 3)
              (setq-local tab-width 3)
	      (setq-local compile-command "gprclean && gprbuild -p -g -cargs -g -O0 -bargs -t && GDK_BACKEND=x11 ./obj/main"))))


;;;; * lsp eglotters
;;;; ** Languages
(use-package eglot
  :hook ((c-mode c++-mode c-ts-mode c++-ts-mode python-mode dockerfile-mode yaml-mode LaTeX-mode typescript-ts-mode tsx-ts-mode rust-ts-mode) . eglot-ensure)
  :bind
  ("C-c r" . eglot-rename)
  ("C-c c" . eglot-code-actions)
  :config

  ;;;; *** C/C++
  (add-to-list 'eglot-server-programs
	       '((c++-mode c-mode c-ts-mode c++-ts-mode)
		 . ("clangd"
		    "--background-index"
		    "--clang-tidy"
		    "--header-insertion=iwyu"
		    "--completion-style=detailed"
		    "--function-arg-placeholders=0"
		    "--fallback-style=LLVM")))

  
  ;;;; *** Python 
  (add-to-list 'eglot-server-programs
               '((python-mode) . ("pyright-langserver" "--stdio")))

  
  ;;;; *** Ada
  (add-to-list 'eglot-server-programs
               '((ada-mode) . ("ada_language_server")))

  
  ;;;; *** Tex 
  ;;(add-to-list 'eglot-server-programs
  ;;             '((latex-mode LaTeX-mode tex-mode) . ("texlab")))

  
  ;;;; ** Format on save 
  (add-hook 'before-save-hook
	    (lambda ()
	      (when (and (eglot-managed-p) 
			 (derived-mode-p
			  'c++-mode
			  'c-mode
			  'python-mode
			  'rust-ts-mode
			  'java-mode
			  'java-ts-mode
			  'ada-mode))
		(eglot-format-buffer)))))


(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
