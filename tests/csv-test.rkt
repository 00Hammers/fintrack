#lang racket

(require rackunit
         "../transaction.rkt"
         "../csv.rkt")

(define loading-test-file "loading-test-file.csv")

(define expected-initial-transactions
  (list (raw-trans->trans (trans "20260920" "uscita" "3.70" "trasporto" "metro" "giornaliero"))
        (raw-trans->trans (trans "20260903" "entrata" "1900" "stipendio" "mensilità" "nil"))
        (raw-trans->trans (trans "20260901" "uscita" "645" "shibari" "gold" "nil"))
        (raw-trans->trans (trans "20260828" "uscita" "10" "cibo" "amici" "kebab"))
        (raw-trans->trans (trans "20260817" "uscita" "19" "cibo" "amici" "cinese"))))

(test-case
 "Proprietà di round-trip tra line->trans e trans->line")

(test-case
 "Testing load-transactions-from-csv, hence line->trans"
 (define initial-transactions
   (load-transactions-from-csv loading-test-file))

 (check-equal? (length initial-transactions) (length expected-initial-transactions))

 (for ([t1 initial-transactions]
       [t2 expected-initial-transactions])
   (check-equal? t1 t2)))

(test-case
 "Testing append-transaction-to-csv, hence trans->line")