;; dataset
#lang racket

(require "csv.rkt")

(define (load-initial-transactions source)
  (if (eq? source 'csv)
      (load-transactions-from-csv "trans.csv")
      (error 'Inizializzazione "Formato non riconosciuto")))

(define (append-transaction t)
  (append-transaction-to-csv t)
  t)

(provide load-initial-transactions
         append-transaction)