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

(define (frequencies lst)
  (fold-left
    (lambda (acc x)
      (let ((entry (assoc x acc)))
        (if entry
            (map (lambda (p)
                   (if (equal? (car p) x)
                       (cons x (+ 1 (cdr p)))
                       p))
                 acc)
            (cons (cons x 1) acc))))
    '()
    lst))

(define freq (frequencies input))
    
(define (loop colors wp acc)
  (if (null? colors)
      acc
      (let* ((color (car colors))
             (entry (assv color freq))
             (n (if entry (cdr entry) 0)))
        (if (zero? n)
            (loop (cdr colors) wp acc)
            (loop (cdr colors)
                  color
                  (+ acc
                     (get-dist dbl-pattern wp color)
                     (* 6 (- n 1))))))))

(display (loop '(#\r #\v #\b #\g #\y #\o) #\r 0))
(newline)


(define (run-program prog wp acc)
	(if (null? prog)
		acc
		(run-program (cdr prog) (car prog) (+ acc (get-dist dbl-pattern wp (car prog))))
	)
)

(newline)

(display "Part 2")
(newline)
(display "Input size: ")
(display (length input))
(newline)
;(display input)
;(newline)
