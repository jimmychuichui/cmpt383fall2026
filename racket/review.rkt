(/ (* (+ 18 6) (- 10 4)) 2)

(define (clamp n low high)
    (cond [(< x low) low]
          [(> x high) high]
          [else x]
    )
)

(first (rest (first (rest '(a (b c) d e)))))

(cons (first '(a (b c) d e)) (cons (last '(a (b c) d e)) '()))


(define (my-last lst)
   (cond [(empty? lst) '()]
         [(empty? (rest lst)) (first lst)]
         [else (my-last (rest lst))]
   )

)
