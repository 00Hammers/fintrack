;; dataset
#lang racket

(require "csv.rkt"
         racket/path)

(define (load-initial-transactions path)
  (define extension
    (path-get-extension path))
  
  (cond [(equal? extension #".csv")
         (load-transactions-from-csv path)]
        [else
         (error 'load-initial-transactions
             "Formato non supportato: ~a"
             path)]))

(define (append-transaction t path)
  (define extension
    (path-get-extension path))
  
  (append-transaction-to-csv t path)
  t)

(provide load-initial-transactions
         append-transaction)