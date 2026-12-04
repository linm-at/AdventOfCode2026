(library (Day01 common)
    (export get-input)
    (import (rnrs))

    (define (get-input)
        (map string->number
        	(filter (lambda (s) (not (string=? s "")))
        		(call-with-input-file "inputs/day01.txt"
            		(lambda (port)
                		(let loop ((lines '()))
                    		(let ((line (get-line port)))
                        		(if (eof-object? line)
                            		(reverse lines)
                            		(loop (cons line lines)))))))))))
