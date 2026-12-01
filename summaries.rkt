;;summaries.rkt
#lang racket

(require "transaction.rkt"
         "predicates.rkt")

(define (entrate t)
  (filter entrata? t))

(define (uscite t)
  (filter uscita? t))

(define (risparmi t)
  (filter risparmio? t))

(define (crediti t)
  (filter credito? t))

(define (total transactions)
  (for/sum ([t transactions])
    (amount t)))

(define (saldo t)
  (- (total (entrate t)) (total (uscite t)) (total (risparmi t))))

(define (summary t)
  (list
   (cons 'saldo (saldo t)) 
   (cons 'entrate (total (entrate t))) 
   (cons 'uscite (total (uscite t))) 
   (cons 'risparmi (total (risparmi t)))
   (cons 'crediti (total (crediti t)))))

(provide entrate uscite risparmi crediti
         total
         saldo
         summary)