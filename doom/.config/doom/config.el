;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;; Windows registers Nerd Fonts under a shorter family name ("NF" for "Nerd Font").
(setq doom-font (font-spec :family (if (featurep :system 'windows)
                                       "JetBrainsMono NF"
                                     "JetBrainsMono Nerd Font")
                           :size 14))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-tokyo-night)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")

;; Only list projects manually added to the list
(setq projectile-track-known-projects-automatically nil)

;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.

;; Press "jk" or "kj" quickly in insert mode to return to normal mode
(after! evil-escape
  (setq evil-escape-key-sequence "jk"))

;; Make ';' open the ex command line, the same as ':'
;; Stop evil-snipe from claiming ';' and ',' for repeating f/t/s motions.
;; This has to be set before evil-snipe loads, so it isn't wrapped in `after!'.
(setq evil-snipe-override-evil-repeat-keys nil)
(map! :nmv ";" #'evil-ex)

;; Show a vertical ruler at column 80 in every buffer. The column is pinned to
;; 80 rather than following `fill-column', so modes that change `fill-column'
;; (e.g. git commit messages use 72) don't move the line.
(setq-default display-fill-column-indicator-column 80)
(global-display-fill-column-indicator-mode +1)

(add-hook 'org-mode-hook #'org-modern-mode)

(after! org-modern
  (setq org-modern-star '("◉" "○" "✸" "✿")))

(after! org
  (setq org-auto-align-tags nil
        org-tags-column 0
        org-fold-catch-invisible-edits 'show-and-error
        org-special-ctrl-a/e t
        org-insert-heading-respect-content t
        org-hide-emphasis-markers t))

;; Turn on Inlay hints
(after! lsp-mode
  (setq lsp-inlay-hint-enable t))

;; Doom hides Flycheck's popup while lsp-ui's sideline is on; turn the sideline off.
(setq lsp-ui-sideline-enable nil)

;; The emacs systemd user service doesn't inherit the login shell's PATH, so
;; rustup's proxies (rust-analyzer, cargo, rustc) in ~/.cargo/bin aren't found.
(let ((cargo-bin (expand-file-name "~/.cargo/bin")))
  (when (file-directory-p cargo-bin)
    (add-to-list 'exec-path cargo-bin)
    (setenv "PATH" (concat cargo-bin path-separator (getenv "PATH")))))

(after! lsp-rust
  (setq lsp-rust-analyzer-display-chaining-hints t
        lsp-rust-analyzer-display-parameter-hints t
        lsp-rust-analyzer-display-closure-return-type-hints t))
