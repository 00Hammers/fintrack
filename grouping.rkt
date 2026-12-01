;; grouping.rkt
#lang racket

; GROUP BY implementata con un hash
(define (group-by transactions selector)
  (define groups (make-hash))
  (for ([t transactions])
    (hash-update! groups            ; hash table
                  (selector t)      ; key
                  (lambda (group)   ; updater, mappa il nuovo val associato a key
                    (cons t group))
                  (lambda () '()))) ; failure-result
  groups)
;

(provide group-by)