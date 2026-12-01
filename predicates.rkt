;; predicates.rkt
#lang racket

(require "transaction.rkt")

; predicati
(define (year=? y)
  (lambda (t)
    (string=? (year t) y)))

(define (month=? m)
  (lambda (t)
    (string=? (month t) m)))

(define (type=? val)
  (lambda (t)
    (eq? (type t) val)))

(define (category=? c)
  (lambda (t)
    (string=? (category t) c)))

(define (entrata? t)
  (eq? (type t) 'entrata))

(define (uscita? t)
  (eq? (type t) 'uscita))

(define (risparmio? t)
  (eq? (type t) 'risparmio))

(define (credito? t)
  (eq? (type t) 'credito))
;

(provide year=? month=?
         type=?
         category=?
         entrata? uscita? risparmio? credito?)