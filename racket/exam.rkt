#lang tiny-lisp

(define (interleave A B) 
    (cond [(empty? A) '()]
          [else (cons (first A) (interleave B (rest A))) 

)
