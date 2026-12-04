(import (rnrs)
        (rnrs sorting)
        (only (srfi :1 lists) take)
        (Day01 common))

(define (vector->alist vec)
  (do ((i (- (vector-length vec) 1) (- i 1))
       (lst '() (cons (cons i (vector-ref vec i)) lst)))
      ((< i 0) lst)))

(define input (get-input))

(display "Part 1")
(newline)
(display "Input size: ")
(display (length input))
(newline)

(define commonality (make-vector (+ 1 (apply max input)) 0))

; I know mutation is sinful, call the FP police on me if you want
(for-each
  (lambda (x)
    (vector-set! commonality x (+ 1 (vector-ref commonality x))))
  input)


(display (apply * (map car (take (list-sort (lambda (a b) (> (cdr a) (cdr b))) (vector->alist commonality)) 3))))

(newline)

