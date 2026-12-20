#lang racket

(require rackunit
         "../transaction.rkt"
         "../csv.rkt")

(define initial-file "initial-test-file.csv") ; will also be used to repopulate popoulated-file
(define initial-file-length 5)

(define populated-file "populated-test-file.csv") 

(define empty-file
  (call-with-output-file "empty-test-file.csv"
    void
    #:exists 'truncate))
  
(define (reset-populated-file!)
  (display-to-file (file->lines initial-file)
                   populated-file
   #:exists 'replace)
  populated-file)

(define t
  (raw-trans->trans (trans "20260920" "uscita" "3.70" "trasporto" "metro" "giornaliero")))

(define expected-initial-transactions
  (list (raw-trans->trans (trans "20260920" "uscita" "3.70" "trasporto" "metro" "giornaliero"))
        (raw-trans->trans (trans "20260903" "entrata" "1900" "stipendio" "mensilità" "nil"))
        (raw-trans->trans (trans "20260901" "uscita" "645" "shibari" "gold" "nil"))
        (raw-trans->trans (trans "20260828" "uscita" "10" "cibo" "amici" "kebab"))
        (raw-trans->trans (trans "20260817" "uscita" "19" "cibo" "amici" "cinese"))))

(test-case
 "Proprietà di round-trip tra line->trans e trans->line"
 (define reconstructed-t
   (raw-trans->trans (line->trans (trans->line t))))
 
 (check-equal? reconstructed-t t))

(test-case
 "Testing load-transactions-from-csv, hence line->trans"
 (define initial-transactions
   (load-transactions-from-csv initial-file))

 (check-equal? (length initial-transactions) (length expected-initial-transactions))

 (for ([t1 initial-transactions]
       [t2 expected-initial-transactions])
   (check-equal? t1 t2)))

(test-case
 "Testing append-transaction-to-csv to empty file, hence trans->line")

(test-case
 "Testing append-transaction-to-csv to existing file, hence trans->line")