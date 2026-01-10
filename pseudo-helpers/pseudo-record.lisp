

(in-package "PS")

(defvar *pseudo-records*
       (make-hash-table))

(defun reset-record-table ()
  (setf *pseudo-records* (make-hash-table)))

(defun pseudo-make-record (len key)
  (when (gethash key *pseudo-records*)
    (error "Key: ~s already exists in ~S" key '*pseudo-records*))
  (let ((record (gensym)))
    (setf (get record :is-pseudo-record) t)
    (setf (get record :length) len)
    (setf (gethash key *pseudo-records*) record)))

(defun pseudo-record-p (object)
  (and (symbolp object)
       (get object :is-pseudo-record)))

(defun pseudo-record-length (record)
  (get record :length))


(defun pseudo-record-ref (record index)
  (get record index))

(defun set-pseudo-record (record index val)
  (setf (get record index) val))
