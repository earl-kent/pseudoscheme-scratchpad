
; Script to load the Scheme48 linker into Lucid Common Lisp.

;; To boot up scheme48 in pseudoscheme
;;
;; 1) link pseudoscheme directory to root scheme48 directory.
;;    ln -s /path/to/pseudoscheme/src pseudo
;;
;; 2) Lauch Common Lisp from root Scheme48 root directory, making sure
;;    that *default-pathname-defaults* matches.


;; Tasks
;; - build a REPL interface for WebAssembly
;; - Port virtual machine needs to be ported to WebAssembly
;; - Common Lisp environment
;; - Full scale, tooled debugging environment for web assembly.
;; - flatload-package linker-etc
;; - Create a scheme specific buffer tied to the slime buffer.




;; Misc declarations to get rid of warnings:

(declaim (ftype function
		common-lisp-user::designate-pseudoscheme-directory
		common-lisp-user::load-clever-loader
		common-lisp-user::load-pseudoscheme-eval
		common-lisp-user::load-pseudoscheme-run-time
		common-lisp-user::load-pseudoscheme-translator
		common-lisp-user::pseudo-pathname
		common-lisp-user::filename-preferred-case
		common-lisp-user::load-pseudoscheme-run-time-file
		common-lisp-user::load-pseudoscheme-translated
		common-lisp-user::load-pseudoscheme-run-time-file))




(defun string-append (&rest rest)
  (apply #'concatenate (cons 'string rest)))



(defvar pseudoscheme-directory "pseudo/")
(load (string-append pseudoscheme-directory "loadit"))
(setq *use-scheme-read* t)
(load-pseudoscheme (string-append pseudoscheme-directory))


;; Helpers for operating under scheme.
;; - To access common lisp symbols, e.g.,
;;   (#.'cl:format #.''cl:t "*package*: ~s" #.'cl:*package*)
;; - To restart scheme after error:
;;   (#.'cl:in-package "COMMON-LISP")
;;   (ps:scheme)

(progn (revised^4-scheme::define-sharp-macro #\.
	 #'(lambda (c port)
	     (declare (ignore c))
	     (read-char port)
	     (eval (let ((*readtable* ps::scheme-readtable))
		     (read port)))))
       (values))


;; Appears to not be used
;; (defun enable-lisp-packages ()
;;   (setq *scheme-read* ps:scheme-readtable)
;;   (values))

(defun disable-lisp-packages ()
  (setq *readtable* ps::roadblock-readtable)
  (values))

(ps:scheme)


(#.'cl:format #.''cl:t "*package*: ~s~%" #.'cl:*package*)


(define (string-downcase s)
	(#.'cl:string-downcase s))


(benchmark-mode)

;;(load "defpackage.scm")
(load "env/defpackage.scm")
;; (load "flatload.scm")
(load "alt/flatload.scm")

(load-configuration "alt-packages.scm")
(load-configuration "comp-packages.scm")
(load-configuration "more-packages.scm")
(load-configuration "rts-packages.scm")





; Make no more bootstrap structures - clobber its definition as syntax.
(define (make-structure . rest) (error "make-structure" rest))


;; Remove generic.fasl & record.fasl in order to see why those
;; successfully load.

(let ((#.'clever-load:*compile-if-necessary-p* #t))
  (let ((#.'ps:*scheme-read* #.'#'ps::scheme-read-using-commonlisp-reader))
    (#.'cl:format #.''cl:t "ps:*scheme-read*: ~s~%" #.'ps:*scheme-read*)
    (load "alt/pseudoscheme-record")
    (load "alt/pseudoscheme-features")
    (inhibit-usual-structures!)
    ;; Notes regarding the FLATLOAD-PACKAGE problem.
    ;;
    ;; - FLATLOAD-PACKAGE is a 'primitive' version of loading
    ;;   packages. In particular it loads all files into the 'global'
    ;;   namespace, disoboying the define-signature specification.
    ;;
    ;; - The problem with flatloading the LINKER-ETC package is that
    ;;   it depends on the the TABLE package, defined in
    ;;   comp-packages.scm The problematic file "rts/table.scm" which
    ;;   causes a an error because SCHEME::MAKE-RECORD is undefined.
    ;;
    ;; - In general files in the rts directory depend on the runtime
    ;;   system define in vm.
    ;;
    ;; - So the question is do we create a pseudoscheme compatability
    ;;   layer for vm (e.g., SCHEME::MAKE-RECORD) or do we create a
    ;;   pseudoscheme comapatability layer for rts (e.g.,
    ;;   MAKE-TABLE). Perhaps the decision should be informed by
    ;;   subsequent versions of scheme-48?
    ;;
    ;; (flatload-package linker-etc)
    ))


(quit)


;; (let ((#.'clever-load:*compile-if-necessary-p* #t))
;;   (let ((#.'ps:*scheme-read* #.'#'ps::scheme-read-using-commonlisp-reader))
;;     (load "alt/pseudoscheme-record")
;;     (load "alt/pseudoscheme-features"))
;;   ;; Inhibit FLATLOAD from loading the vanilla versions of the packages that
;;   ;; we have just made available.
;;   (inhibit-usual-structures!)
;;   (flatload-package linker-etc))

;; (define-syntax struct-list    ;not in config.sbin
;;   (syntax-rules ()
;;     ((struct-list name ...) (list (cons 'name name) ...))))
;; (set-kludge-eval-for-syntax! (lambda () eval-for-syntax))
;; (reset-packages-state!)
;; (quit)

;; (defun disksave-restart-function ()
;;   (format t "~&Scheme48 linker.~2%")
;;   ;; (hax:init-interrupt-delivery)
;;   (ps:scheme)
;;   (terpri))
;; (defun dump-linker ()
;;   (lcl:disksave "link/linker-in-lucid" :gc t :full-gc t :verbose t
;; 		:restart-function #'disksave-restart-function))
;; ;(dump-linker)
;; ;(lcl:quit)
