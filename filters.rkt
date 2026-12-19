;; filters.rkt
#lang racket

(require "transaction.rkt"
         "predicates.rkt")

(define (and-filter p q)
  (lambda (t)
    (and (p t) (q t))))

(define (or-filter p q)
  (lambda (t)
    (or (p t) (q t))))

(define (not-filter p)
  (lambda (t)
    (not (p t))))

(define (filter-by-category c transactions)
  (filter (category=? c) transactions))

(define (filter-by-year y transactions)
  (filter (year=? y) transactions))

(define (filter-by-month m transactions)
  (filter (month=? m) transactions))

(provide and-filter or-filter not-filter
         filter-by-category filter-by-year filter-by-month)