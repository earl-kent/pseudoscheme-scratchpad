








(define (make-record len key)
  (#.'ps::pseudo-make-record len key))


(define (record? object)
  (#.'ps::pseudo-record-p object))


(define (record-length record)
  (#.'ps::pseudo-record-length record))


(define (record-ref  record index)
  (#.'ps::pseudo-record-ref record index))


(define (record-set! record index val)
  (#.'ps::set-pseudo-record record index val))
