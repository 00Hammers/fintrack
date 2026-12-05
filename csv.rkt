;; csv.rkt
#lang racket

(require "transaction.rkt")

(define csv-file "/tests/test-file.csv")

(define (line->trans line)
  (apply trans (string-split line ",")))

(define (trans->line t)
  (format "~a,~a,~a,~a,~a,~a"
          (date t)
          (type t)
          (amount t)
          (category t)
          (sub-category t)
          (note t)))

(define (append-transaction-to-csv t)
  (call-with-output-file csv-file
    #:exists 'append
    (lambda (out)
      (fprintf out "~a\n" (trans->line t))))
  t)

(define (load-transactions-from-csv path)
  (with-input-from-file path
    (lambda ()
      (for/list ([line (in-lines)])
        (raw-trans->trans
         (line->trans line))))))

(provide load-transactions-from-csv
         append-transaction-to-csv
         line->trans
         trans->line)
