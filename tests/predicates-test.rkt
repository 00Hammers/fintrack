#lang racket

(require rackunit
         "../transaction.rkt"
         "../predicates.rkt")

(define t-entrata
  (raw-trans->trans (trans "20261219" "entrata" "190000" "stipendio" "quindicesima" "sono ricco")))

(define t-uscita
  (raw-trans->trans (trans "20261219" "uscita" "190" "shibari" "workshop" "kuro")))

(define t-risparmio
  (raw-trans->trans (trans "20261219" "risparmio" "400" "" "" "")))

(define t-credito
  (raw-trans->trans (trans "20261219" "credito" "19" "regali" "compleanno" "ho anticipato dindi")))

(test-case
 "Predicati sulla data"
 (check-pred (year=? "2026") t-entrata)
 (check-pred (month=? "12") t-entrata))

(test-case
 "Predicati sul tipo"
 (check-pred (type=? 'entrata) t-entrata)
 (check-pred (type=? 'uscita) t-uscita)
 (check-pred (type=? 'risparmio) t-risparmio)
 (check-pred (type=? 'credito) t-credito))