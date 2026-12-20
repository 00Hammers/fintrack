;;fin-core.rkt
#lang racket

(require "transaction.rkt"
         "dataset.rkt")

(define csv-file "file.csv")

(define months
  (list "01" "02" "03" "04" "05" "06" "07" "08" "09" "10" "11" "12"))

(define month-names
  (list "gen" "feb" "mar" "apr" "mag" "giu" "lug" "ago" "set" "ott" "nov" "dic"))

(define (month->month-name m)
  (list-ref month-names (- (string->number m) 1)))

(define (print-trans ts)
  (display ts))

(define (category-column ts)
  (remove-duplicates
   (map category ts)))

(define (add-transaction! t)
  (append-transaction t csv-file)
  (set! transactions
        (cons (trans t) transactions))
  t)
  
(define transactions
  (load-initial-transactions csv-file))

(define (get-transactions)
  transactions)

(provide get-transactions
         add-transaction!)