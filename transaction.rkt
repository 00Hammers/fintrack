;; transaction.rkt
#lang racket

(struct trans
  (date
   type
   amount
   category
   sub-category
   ;repetition
   note)
  #:transparent)

(define trans-types
  '(entrata uscita risparmio credito))

(define (raw-trans->trans t)
  (trans
   (trans-date t)
   (string->symbol (trans-type t))
   (string->number (trans-amount t))
   (trans-category t)
   (trans-sub-category t)
   (trans-note t)))

; getters/selectors
(define (date t)
  (trans-date t))

(define (amount t)
  (trans-amount t))

(define (type t)
  (trans-type t))

(define (category t)
  (trans-category t))

(define (sub-category t)
  (trans-sub-category t))

(define (note t)
  (trans-note t))

(define (year t)
  (substring (trans-date t) 0 4))

(define (month t)
  (substring (trans-date t) 4 6))

(define (day t)
  (substring (trans-date t) 6 8))
;

(provide trans
         raw-trans->trans
         trans-types
         date amount type category sub-category note
         year month day)