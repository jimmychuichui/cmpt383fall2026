#lang tiny-lisp

;;
;; CMPT 383: Tiny Lisp Group Practice
;; Fill-in version of tiny_lisp_practice.md
;;
;; Group members:
;;   1.
;;   2.
;;   3.
;;
;; HOW TO USE
;;
;; - Open this file in DrRacket (tiny-lisp must be installed: see
;;   tiny-lisp/README.md) and click Run. Every test should print FAIL at first.
;;
;; - For each problem:
;;     1. Write the RECURSIVE IDEA first, as 2 or 3 bullet points in the
;;        comment block. Example, for length:
;;          - return 0 if the list is empty
;;          - otherwise, return 1 plus the length of the rest of the list
;;     2. THEN replace 'todo with your code.
;;     3. Click Run. When all of the problem's tests print '(ok ...), move on.
;;
;; - Each test prints either
;;      '(ok <expression>)
;;   or
;;      '(FAIL <expression> got <your answer> expected <correct answer>)
;;
;; RULES
;;
;; - Recursion only: no filter/fold/map. Write it in the same style as
;;   tiny_lisp_intro.md.
;; - tiny-lisp has no if: use cond.
;; - Only these primitives exist:
;;     quote cond else let let* define lambda and or
;;     + - * / < > <= >= = sqrt sin cos
;;     not error
;;     equal? symbol? number? boolean? list? pair? even? odd?
;;     cons list first rest empty?
;;   (no length, append, if, map, ...)
;;
;; ROLES (groups of 3, swap after each problem)
;;
;; - Driver:    types the code, but doesn't decide what to write.
;; - Navigator: decides what code to write and tells the driver.
;; - Tester:    predicts what each test should print, tries extra examples in
;;              the interactions window, and looks for missing cases.
;;
;; This is a non-AI activity! Turn off all AI support.
;;
;; When you're done, submit this file to your Canvas TA group.
;;


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Problem 1: count-evens
;;
;; (count-evens L) returns how many even numbers are in the list of
;; integers L.
;;
;;   > (count-evens '())
;;   0
;;   > (count-evens '(1 3 5))
;;   0
;;   > (count-evens '(1 2 3 4 6))
;;   3
;;
;; Hint: very similar to count in the notes, but don't call count.
;;
;; Recursive idea:
;;   -
;;   -
;;   -
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (count-evens L)
  (cond [(empty? L) 0]
        [(even? (first L)) (+ 1 (count-evens (rest L)))]
        [else (+ 0 (count-evens (rest L)))]))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Problem 2: max-of
;;
;; (max-of L) returns the largest number in the list L. If L is empty,
;; call error.
;;
;;   > (max-of '(5))
;;   5
;;   > (max-of '(3 9 2 7))
;;   9
;;   > (max-of '(-4 -1 -8))
;;   -1
;;   > (max-of '())
;;   . . max-of: empty list
;;
;; Recursive idea:
;;   -
;;   -
;;   -
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (max-of L)
  (max-of-accu -1000000 L))

(define (max-of-accu max L)
  (cond [(empty? L) (error "max-of: empty list")]
        [(and (empty? (rest L)) (> (first L) max)) (first L)]
        [(empty? (rest L)) max]
        [(> (first L) max) (max-of-accu (first L) (rest L))]
        [else (max-of-accu max (rest L))]))
        

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Problem 3: zip
;;
;; (zip A B) returns a list of 2-element lists that pair up the
;; corresponding elements of A and B. If one list is longer than the
;; other, the extra elements are ignored.
;;
;;   > (zip '(a b c) '(1 2 3))
;;   '((a 1) (b 2) (c 3))
;;   > (zip '(a b c) '(1))
;;   '((a 1))
;;   > (zip '() '(1 2))
;;   '()
;;
;; Recursive idea:
;;   -
;;   -
;;   -
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (zip A B)
  (cond [(or (empty? A) (empty? B)) '()]
        [else (cons (list (first A) (first B)) (zip (rest A) (rest B)))]

   )
  )


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Problem 4: sorted?
;;
;; (sorted? L) returns #t if the numbers in L are in ascending order, and
;; #f otherwise. Duplicates are allowed, so '(1 2 2 5) is sorted. The
;; empty list and lists with one element are sorted.
;;
;;   > (sorted? '())
;;   #t
;;   > (sorted? '(1 2 2 5))
;;   #t
;;   > (sorted? '(1 2 3 0))
;;   #f
;;
;; Recursive idea:
;;   -
;;   -
;;   -
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (sorted? L)
  (cond [(empty? L) #t]
        [(empty? (rest L)) #t]
        [(and (<= (first L) (first (rest L))) (sorted? (rest L)))]
        [else #f]))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Problem 5: range
;;
;; (range n) returns the list of integers from 0 up to, but not
;; including, n. You can assume n is a non-negative integer.
;;
;;   > (range 0)
;;   '()
;;   > (range 1)
;;   '(0)
;;   > (range 5)
;;   '(0 1 2 3 4)
;;
;; Recursive idea:
;;   -
;;   -
;;   -
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (range n)
  (range-accu (- n 1) '())
)

(define (range-accu i acc)
  (cond [(< i 0) acc]
        [else (range-accu (- i 1) (cons i acc))]
        )


  )


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;
;; TESTS: add your own at the end of each group if you like
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (check expr actual expected)
  (cond [(equal? actual expected) (list 'ok expr)]
        [else (list 'FAIL expr 'got actual 'expected expected)]))

;; Problem 1: count-evens
(check '(count-evens '())            (count-evens '())            0)
(check '(count-evens '(1 3 5))       (count-evens '(1 3 5))       0)
(check '(count-evens '(2))           (count-evens '(2))           1)
(check '(count-evens '(1 2 3 4 6))   (count-evens '(1 2 3 4 6))   3)
(check '(count-evens '(-2 0 7))      (count-evens '(-2 0 7))      2)

;; Problem 2: max-of
;; (also try (max-of '()) in the interactions window: it should raise an error)
(check '(max-of '(5))                (max-of '(5))                5)
(check '(max-of '(3 9 2 7))          (max-of '(3 9 2 7))          9)
(check '(max-of '(9 3 2))            (max-of '(9 3 2))            9)
(check '(max-of '(2 3 9))            (max-of '(2 3 9))            9)
(check '(max-of '(-4 -1 -8))         (max-of '(-4 -1 -8))         -1)
(check '(max-of '(4 4 4))            (max-of '(4 4 4))            4)
(check '(max-of '(1/3 1/2 1/4))      (max-of '(1/3 1/2 1/4))      1/2)

;; Problem 3: zip
(check '(zip '() '())                (zip '() '())                '())
(check '(zip '(a b c) '(1 2 3))      (zip '(a b c) '(1 2 3))      '((a 1) (b 2) (c 3)))
(check '(zip '(a b c) '(1))          (zip '(a b c) '(1))          '((a 1)))
(check '(zip '() '(1 2))             (zip '() '(1 2))             '())
(check '(zip '(x (y z)) '((1 2) 3))  (zip '(x (y z)) '((1 2) 3))  '((x (1 2)) ((y z) 3)))

;; Problem 4: sorted?
(check '(sorted? '())                (sorted? '())                #t)
(check '(sorted? '(5))               (sorted? '(5))               #t)
(check '(sorted? '(1 2 3))           (sorted? '(1 2 3))           #t)
(check '(sorted? '(1 2 2 5))         (sorted? '(1 2 2 5))         #t)
(check '(sorted? '(-3 -1 0 1/2))     (sorted? '(-3 -1 0 1/2))     #t)
(check '(sorted? '(3 1 2))           (sorted? '(3 1 2))           #f)
(check '(sorted? '(1 2 3 0))         (sorted? '(1 2 3 0))         #f)

;; Problem 5: range
(check '(range 0)                    (range 0)                    '())
(check '(range 1)                    (range 1)                    '(0))
(check '(range 2)                    (range 2)                    '(0 1))
(check '(range 5)                    (range 5)                    '(0 1 2 3 4))
