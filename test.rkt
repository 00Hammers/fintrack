#lang racket

(require "fin-core.rkt")

(aggrega (by-year (by-month uscite) "2026") trans-amount +)