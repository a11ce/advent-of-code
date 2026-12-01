#lang racket

(require "../../aoc.rkt")

(year 2026)
(day 1)

(let* ([l (map string->number (input-lines))]
       [c (map (lambda (e) (cons e (count (lambda (o) (equal? e o)) l))) l)]
       [d (map car (group-by identity c))]
       [s (sort d (lambda (a b) (> (cdr a) (cdr b))))]
       [p1 (lambda (l)
             (apply * (map car (list (first l) (second l) (third l)))))])
  (submit1 (p1 s))
  (submit2 (p1 (reverse s))))
