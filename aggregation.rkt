;; aggregation.rkt
#lang racket

(struct aggregatore
  (init updater result)
  #:transparent)

; aggregatori
(define (aggregate groups selector agg)
  (for/hash ([(key ts) groups])
    (define state
      (for/fold ([state (aggregatore-init agg)])
                ([t ts])
        ((aggregatore-updater agg) state
                                   (selector t))))
    (values key
            ((aggregatore-result agg) state))))

(define somma
  (aggregatore
   0

   (lambda (state val)
     (+ state val))

   (lambda (state)
     state)))

(define media
  (aggregatore
   (cons 0 0)

   (lambda (state val)
     (cons (+ (car state) val)
           (add1 (cdr state))))

   (lambda (state)
     (/ (car state)
        (cdr state)))))

(define conta
  (aggregatore
   0

   (lambda (state val)
     (add1 state))

   (lambda (state)
     state)))

(define minimo
  (aggregatore
   empty

   (lambda (state val)
     (if (or (empty? state) (< val state))
         val
         state))

   (lambda (state)
     state)))

(define massimo
  (aggregatore
   empty

   (lambda (state val)
     (if (or (empty? state) (> val state))
         val
         state))

  (lambda (state)
     state)))
;

(provide aggregate
         somma media conta
         minimo massimo)