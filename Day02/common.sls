(library (Day02 common)
    (export get-input)
    (import (rnrs))

    (define (get-input)
        (call-with-input-file "inputs/day02.txt"
            (lambda (port) (string->list (get-line port))))))
