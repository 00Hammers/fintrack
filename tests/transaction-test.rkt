#lang racket

(require rackunit
         "../transaction.rkt")

(define t
  (raw-trans->trans (trans "20261219" "entrata" "190000" "stipendio" "quindicesima" "sono ricco")))

(test-case
 "Creazione/trasformazione transazione e selettori di trans"
 (check-equal? (date t) "20261219")
 (check-equal? (type t) 'entrata)
 (check-equal? (amount t) 190000)
 (check-equal? (category t) "stipendio")
 (check-equal? (sub-category t) "quindicesima")
 (check-equal? (note t) "sono ricco"))

(test-case
 "Selettori per giorno, mese e anno"
 (check-equal? (year t) "2026")
 (check-equal? (month t) "12")
 (check-equal? (day t) "19"))
