(in-package #:zukuvu)

(defclass comment-stream (ngray:fundamental-character-output-stream)
  ((%target :reader target
            :initarg :target
            :initform *standard-output*)))

(defmethod ngray:stream-write-char ((stream comment-stream) character)
  (with-accessors ((target target))
      stream
    (when (and (char/= character #\;)
               (ngray:stream-start-line-p stream))
      (write-string "; " target))
    (write-char character target)))

(defmethod ngray:stream-line-column ((stream comment-stream))
  (ngray:stream-line-column (target stream)))

(defmethod ngray:stream-finish-output ((stream comment-stream))
  (ngray:stream-finish-output (target stream)))

(defmethod ngray:stream-clear-output ((stream comment-stream))
  (ngray:stream-clear-output (target stream)))

(defun repl ()
  (loop with *print-pretty* = t
        with output-stream = (make-instance 'comment-stream)
        ;with *package* = (find-package '#:common-lisp-user)
        for - being each object
        for results = (let ((*standard-output* output-stream)
                            (*error-output* output-stream))
                        (multiple-value-list (eval -)))
        for *** = nil then **
        for ** = nil then *
        for * = (car results)
        for /// = nil then //
        for // = nil then /
        for / = results
        for +++ = nil then ++
        for ++ = nil then +
        for + = -
        do (fresh-line)
        when results
          do (pprint-logical-block (nil nil :per-line-prefix "; ")
               (pprint-logical-block (nil results :prefix "=> ")
                 (loop (write (pprint-pop))
                       (pprint-exit-if-list-exhausted)
                       (write-string ", ")
                       (pprint-newline :fill))))
             (fresh-line)
        else
          do (write-line "; => ⟨no values⟩")))
