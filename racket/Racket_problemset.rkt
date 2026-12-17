#lang racket

;;
;; CMPT 383: Racket Problem Set
;;
;; Instructions:
;;
;; - Replace each 'todo with your solution.
;;
;; - Don't use loops or built-in functions that do the same thing.
;;   Use recursion and basic functions like first, rest, empty?, cons,
;;   append, and member, or higher-order functions like map, filter,
;;   and fold-right.
;;
;; - Click Run. Every test at the bottom of the file prints either
;;
;;      ok    <expression>
;;
;;   or
;;
;;      FAIL  <expression>
;;            got:      <your answer>
;;            expected: <correct answer>
;;
;; - You're done with a question when all of its tests print ok.
;;
;; - Treat this as a non-AI activity: turn off AI support and work it
;;   out yourself.
;;

;;
;; Question 1
;;
;; Using recursion, (index-of x lst) returns the index of the *first*
;; occurrence of x in lst. The first index is 0. If x is not in lst,
;; return -1.
;;
;;   > (index-of 'a '(a 1 2 3 4))         => 0
;;   > (index-of 'a '(0 1 2 a a))         => 3
;;   > (index-of 'a '(one two three four)) => -1
;;
(define (index-of x lst)
  (index-of-accu x lst 0)
  )

(define (index-of-accu x lst accu)
  (cond [(empty? lst) -1]
        [(equal? (first lst) x) accu]
        [else (index-of-accu x (rest lst) (+ 1 accu))])

 )


;;
;; Question 2
;;
;; (my-subset? lst1 lst2) returns #t just when every element of lst1 is
;; a member of lst2. The empty list is a subset of every list.
;;
;; Don't use the built-in subset? anywhere.
;;

(define (in-list? x lst)
  (cond [(empty? lst) #f]
        [(equal? (first lst) x) #t]
        [else (in-list? x (rest lst))]
        )

)

(define (my-subset? lst1 lst2)
  (cond [(empty? lst1) #t]
        [(empty? lst2) #f]
        [else (and (in-list? (first lst1) lst2) (my-subset? (rest lst1) lst2))]
        )
  )

;;
;; Question 3
;;
;; (my-remove-duplicates lst) returns lst with the extra copies of any
;; repeated element removed. The order of the result doesn't matter.
;;
;;   > (my-remove-duplicates '(1 2 3 2))              => '(1 3 2)
;;   > (my-remove-duplicates '(4 4 4))                => '(4)
;;   > (my-remove-duplicates '(up up and a way way))  => '(up and a way)
;;
;; Don't use the built-in remove-duplicates.
;;

(define (my-remove-duplicates-accu lst accu)
  (cond [(empty? lst) accu]
        [(in-list? (first lst) accu)  (my-remove-duplicates-accu (rest lst) accu)]
        [else (my-remove-duplicates-accu (rest lst) (cons (first lst) accu))]

        )
  


  )
(define (my-remove-duplicates lst)
  (my-remove-duplicates-accu lst '())
  )

;;
;; Question 4
;;
;; A consed-out list represents a list using nested calls to cons. The
;; consed-out version of '(a b c) is (cons 'a (cons 'b (cons 'c '()))).
;; Nested sub-lists are consed-out too.
;;
;; (make-consed x) returns the consed-out version of x as a quoted list
;; (so symbols and the empty list inside it are NOT quoted). If x is not
;; a list, return x unchanged.
;;
;;   > (make-consed '())         => '()
;;   > (make-consed '(a b c))    => '(cons a (cons b (cons c ())))
;;   > (make-consed '((a b) c d))
;;   '(cons (cons a (cons b ())) (cons c (cons d ())))
;;
(define (make-consed x)
   (cond [(equal? x '()) '()]
         [(list? (first x)) (cons (make-consed (first x)) (make-consed (rest x)))]
         [else (cons (first x) (make-consed (rest x)))]
         )

  )

;;
;; Question 5
;;
;; Write your own versions of map, filter, and fold-right. Don't use the
;; built-in functions in your implementations.
;;
(define (my-map f lst)
  (cond [(empty? lst) '()]
        [else (cons (f (first lst))
                    (my-map f (rest lst)))]
        )
  )

(define (my-filter pred? lst)
  (cond [(empty? lst) '()]
        [(pred? (first lst)) (cons (first lst)
                                   (my-filter pred? (rest lst)))]
        [else (my-filter pred? (rest lst))]
        )
  )

;; (my-fold-right f init '(a b c)) = (f a (f b (f c init)))
(define (my-fold-right f init lst)
  (cond [(empty? lst) init]
        [else (f (first lst)(my-fold-right f init (rest lst)) )]

        )

  )

;;
;; Question 6
;;
;; Using just ONE call to fold-right (defined below, as in the notes),
;; implement (my-filter-fold pred? lst), which works the same as the
;; built-in filter.
;;
(define (fold-right op init lst)
  (if (empty? lst)
      init
      (op (first lst)
          (fold-right op init (rest lst)))))

(define (my-filter-fold pred? lst)
  (fold-right (lambda (x acc)
                (cond [(pred? x) (cons x acc)]
                      [else acc]))
              '()
              lst)


  )

;;
;; Question 7
;;
;; a) In English, explain the idea of currying:
;;
;;    Your answer:
;;
;;
;;
;; b) (my-curry f) takes a 2-argument function f and returns a curried
;;    version of it, i.e. ((my-curry f) x) returns a function that takes
;;    y and returns (f x y).
;;
(define (my-curry f)
  (lambda (x)
    (lambda (y) (f x y)))
)
;; c) Write an example that uses my-curry (it is also tested below):
;;
;;    Your example:
;;

;;
;; Question 8
;;
;; a) Define the M, I, K, and S combinators as (curried) Racket
;;    functions:
;;
;;      M x     = x x
;;      I x     = x
;;      K x y   = x
;;      S x y z = x z (y z)
;;
(define (M x)
  (x x))

(define (I x)
  x)

(define (K x)
  (lambda (y) x)

  )

(define (S x)
  (lambda (y)
    (lambda (z)
      ((x z) (y z))

      )


    )

  )

;; b) Define I in terms of S and K only.
(define I-from-SK
  ((S K) K)
  )

;;
;; Question 9
;;
;; (evaluate expr) evaluates simple arithmetic expressions:
;;
;;   - numbers are arithmetic expressions
;;   - (x + y), (x - y), (x * y), (x / y) are arithmetic expressions,
;;     where x and y are arithmetic expressions
;;   - if y evaluates to 0 in (x / y), the result is the symbol 'error
;;
;;   > (evaluate '(1 + 2))                => 3
;;   > (evaluate '((1 + 2) * 3))          => 9
;;   > (evaluate '((1 + 2) * (3 - 4)))    => -3
;;   > (evaluate '((5 - 1) / 0))          => 'error
;;
(define (evaluate expr)
  'todo)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; OPTIONAL: Previous questions that won't be covered on the quiz
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;
;; Optional A
;;
;; (if-to-cond e) converts a Racket if form into an equivalent cond form.
;;
;;   > (if-to-cond '(if (= x y) (f x) (g x y)))
;;   '(cond ((= x y) (f x))
;;          (else (g x y)))
;;
(define (if-to-cond e)
  'todo)

;;
;; Optional B
;;
;; a) In Racket, what is the essential difference between functions and
;;    macros?
;;
;;    Your answer:
;;
;;
;; b) Write a macro (show-expr e) that prints like this:
;;
;;   > (show-expr (+ 1 2))
;;   (+ 1 2) evaluates to 3
;;
;;   > (show-expr (first '(a b c)))
;;   (first '(a b c)) evaluates to a
;;
;;   Replace the body below with your own.
;;
(define-syntax-rule (show-expr e)
  (printf "todo\n"))

;; c) What is a hygienic macro? Using real Racket code, give an example
;;    of the problem that hygienic macros solve.
;;
;;    Your answer:
;;
;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: don't change anything below this line
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; (test expr expected) checks expr with equal?.
;; (test-with same? expr expected) checks expr with the given comparison.
;; Errors raised by expr are caught and reported as FAIL.
(define-syntax-rule (test-with same? expr expected)
  (let ([got (with-handlers ([exn:fail? (lambda (e) (list 'error: (exn-message e)))])
               expr)])
    (if (with-handlers ([exn:fail? (lambda (e) #f)]) (same? got expected))
        (printf "ok    ~s\n" 'expr)
        (printf "FAIL  ~s\n      got:      ~s\n      expected: ~s\n" 'expr got expected))))

(define-syntax-rule (test expr expected)
  (test-with equal? expr expected))

;; same elements, any order, no duplicates
(define (same-set? got expected)
  (and (list? got)
       (= (length got) (length expected))
       (andmap (lambda (x) (member x got)) expected)
       #t))

(define (section name) (printf "\n--- ~a ---\n" name))

(section "Question 1: index-of")
(test (index-of 'a '(a 1 2 3 4)) 0)
(test (index-of 'a '(0 1 2 a a)) 3)
(test (index-of 'a '(one two three four)) -1)
(test (index-of 'a '()) -1)
(test (index-of '(1 2) '(a (1) (1 2) b)) 2)

(section "Question 2: my-subset?")
(test (my-subset? '() '()) #t)
(test (my-subset? '() '(1 2)) #t)
(test (my-subset? '(2 1 1) '(1 2)) #t)
(test (my-subset? '(2 1 3) '(1 2)) #f)
(test (my-subset? '(a d (3 1)) '(1 a (3 d))) #f)
(test (my-subset? '((1) (2 2)) '((3 3 3) a (2 2) (1))) #t)
(test (my-subset? '(1) '()) #f)

(section "Question 3: my-remove-duplicates (any order)")
(test-with same-set? (my-remove-duplicates '(1 2 3 2)) '(1 3 2))
(test-with same-set? (my-remove-duplicates '(4 4 4)) '(4))
(test-with same-set? (my-remove-duplicates '(up up and a way way)) '(up and a way))
(test-with same-set? (my-remove-duplicates '()) '())
(test-with same-set? (my-remove-duplicates '((1 2) (1 2) 3)) '((1 2) 3))

(section "Question 4: make-consed")
(test (make-consed '()) '())
(test (make-consed 'a) 'a)
(test (make-consed 5) 5)
(test (make-consed '(a b c)) '(cons a (cons b (cons c ()))))
(test (make-consed '((a b) c d)) '(cons (cons a (cons b ())) (cons c (cons d ()))))
(test (make-consed '((a) b c)) '(cons (cons a ()) (cons b (cons c ()))))

(section "Question 5: my-map, my-filter, my-fold-right")
(test (my-map add1 '(1 2 3)) '(2 3 4))
(test (my-map (lambda (x) (* x x)) '()) '())
(test (my-map first '((a b) (c d))) '(a c))
(test (my-filter even? '(1 2 3 4 5 6)) '(2 4 6))
(test (my-filter symbol? '(a 1 b "c" 2)) '(a b))
(test (my-filter odd? '()) '())
(test (my-fold-right + 0 '(1 2 3 4)) 10)
(test (my-fold-right cons '() '(1 2 3)) '(1 2 3))
(test (my-fold-right - 0 '(1 2 3)) 2)
(test (my-fold-right * 1 '()) 1)

(section "Question 6: my-filter-fold")
(test (my-filter-fold even? '(1 2 3 4 5 6)) '(2 4 6))
(test (my-filter-fold symbol? '(a 1 b "c" 2)) '(a b))
(test (my-filter-fold odd? '()) '())

(section "Question 7: my-curry")
(test (((my-curry +) 3) 4) 7)
(test (((my-curry cons) 'a) '(b c)) '(a b c))
(test (map ((my-curry *) 10) '(1 2 3)) '(10 20 30))

(section "Question 8: combinators")
(test (I 5) 5)
(test ((K 'a) 'b) 'a)
(test (M (lambda (f) 'hi)) 'hi)
(test (((S (lambda (x) (lambda (y) (list x y)))) (lambda (x) (* x 10))) 3) '(3 30))
(test (((S K) K) 7) 7)
(test (I-from-SK 'z) 'z)

(section "Question 9: evaluate")
(test (evaluate 7) 7)
(test (evaluate '(1 + 2)) 3)
(test (evaluate '((1 + 2) * 3)) 9)
(test (evaluate '((1 + 2) * (3 - 4))) -3)
(test (evaluate '((5 - 1) / 0)) 'error)
(test (evaluate '(8 / (6 - 2))) 2)

(section "Optional A: if-to-cond")
(test (if-to-cond '(if (= x y) (f x) (g x y)))
      '(cond ((= x y) (f x)) (else (g x y))))

(section "Optional B: show-expr (check the output by eye)")
(show-expr (+ 1 2))
(show-expr (first '(a b c)))
