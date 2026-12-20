;; dataset
#lang racket

(require "csv.rkt")

(define (load-initial-transactions path)
  (define extension
    (path-get-extension path))
  
  (if (eq? extension ".csv")
      (load-transactions-from-csv path)
      (error 'Inizializzazione "Formato non riconosciuto")))

(define (append-transaction t path)
  (define extension
    (path-get-extension path))
  
  (append-transaction-to-csv t path)
  t)

(provide load-initial-transactions
         append-transaction)