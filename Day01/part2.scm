(import (rnrs)
        (rnrs sorting)
        (only (srfi :1 lists) take)
        (Day01 common))

(define (vector->alist vec)
  (do ((i (- (vector-length vec) 1) (- i 1))
       (lst '() (cons (cons i (vector-ref vec i)) lst)))
      ((< i 0) lst)))

(define input (get-input))

(display "Part 2")
(newline)
(display "Input size: ")
(display (length input))
(newline)

(define commonality (make-vector (+ 1 (apply max input)) #f))

; I know mutation is sinful, call the FP police on me if you want
(for-each
  (lambda (x)
    (define val (vector-ref commonality x))
    (vector-set! commonality x (+ 1 (or val 0))))
    input)

(display (vector->alist commonality))
(newline)

(define filtered-commonality (filter (lambda (x) (cdr x)) (vector->alist commonality)))

(display filtered-commonality)
(newline)

(define least-common
		(list-sort
			(lambda (a b) (< (cdr a) (cdr b)))
				filtered-commonality))

(display least-common)
(newline)

(display (apply * (map car (take least-common 3))))

(newline)

