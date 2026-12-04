(import (rnrs)
        (Day02 common)
		 (only (srfi :1 lists) list-index)
        )

(define input (get-input))
(define pattern '(#\r #\o #\y #\g #\b #\v))
(define dbl-pattern (append pattern pattern))

(define (get-dist pat a b)
	(+ 1 (list-index (lambda (x) (equal? x b)) (cdr (member a pat))))
)

(define (make-lut pat)
	(map (lambda (a)
		(cons a (map (lambda (b) (cons b (get-dist dbl-pattern a b))) pat)))
		pat))

; (display (make-lut pattern))

(define (loop prog wp acc)
	(if (null? prog)
		acc
		(loop (cdr prog) (car prog) (+ acc (get-dist dbl-pattern wp (car prog))))
	)
)

(display (loop input #\r 0))

(newline)

(display "Part 1")
(newline)
(display "Input size: ")
(display (length input))
(newline)
;(display input)
;(newline)
