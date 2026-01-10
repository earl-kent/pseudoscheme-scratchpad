


(in-package "PS")

(eval-when (:compile-toplevel :load-toplevel :execute)
  (reset-record-table)
  (let ((r (pseudo-make-record 10 107)))
    (set-pseudo-record r 0 'zero)
    (set-pseudo-record r 1 'one)
    (and (eq (pseudo-record-ref r 0) 'zero)
	 (eq (pseudo-record-ref r 1) 'one))))
