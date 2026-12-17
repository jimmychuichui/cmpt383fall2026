# CMPT 383 Quiz Redo Exam

Fall 2026: every question from Quiz 1 (Python), Quiz 2 (Racket) and Quiz 3 (Haskell), with the answers removed.

| | |
|---|---|
| **Duration** | 90 minutes (30 minutes per part, the same as the real quizzes) |
| **Coding questions** | **Python:** use correct Python. **Racket:** use Tiny Lisp as defined in lectures and the notes; if you use any function not in Tiny Lisp, you must write it yourself. **Haskell:** use complete and correct Haskell. |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets, etc. |

The answer key is in [quiz_redo_383_fall2026_sol.md](quiz_redo_383_fall2026_sol.md).
Don't open it until you've finished!

| Part | Source | Questions |
|---|---|---|
| A | Quiz 1 (Python) | A1–A4 |
| B | Quiz 2 (Racket / Tiny Lisp) | B1–B6 |
| C | Quiz 3 (Haskell) | C1–C4 |

---

## Part A: Python (Quiz 1)

**A1.** Write a **list comprehension** that evaluates to a list of **all bit-sequences of length 4**. It
should contain just the 16 different 4-bit sequences as tuples of `int`s. The order of the
tuples in the list doesn't matter.

The returned list should look like `[(0, 0, 0, 0), (0, 0, 0, 1), …]`.

```python

[(a, b, c, d) for a in range(2) 
              for b in range(2)
              for c in range(2)
              for d in range(2)]

```

**A2.** Write a function called `transpose(matrix)` that uses **zip and a list comprehension**
to return the *transpose* of the given matrix. Assume the matrix is a list of lists, and each
internal list is the same length. For example:

```python
table = [[1, 2, 3], [4, 5, 6]]
print(transpose(table))   # prints: [[1, 4], [2, 5], [3, 6]]
```



Your function should work with *any* matrix (not just the example!), and the function body
should consist of a single call to `return`.

```python
def transpose(matrix):
   return [list(row) for row in zip(*matrix)]
```

**A3.** State what must be true for a Python object to be an **iterator**. In other words, what is
Python's **iterator protocol**?

```text
Must have __next__ that able to loop to the next item when called
singal StopIteration when reach the end
```

**A4.** Write a **generator** called `enumerate_rev(lst)` that takes a list `lst` and returns an iterator
that iterates over the elements of `lst` in reverse order as shown:

```python
lst = ["cup", "bar", "hat", "bag"]
for value in enumerate_rev(lst):
    print(value)
```

What gets printed:

```text
('bag', 3)
('hat', 2)
('bar', 1)
('cup', 0)
```

**Be precise with the output values.** In particular, be careful with the index values: we want
to see them exactly correct (off by 1 or more will count as a small deduction!).

```python

def enumerate_rev(lst):
      for i in range(len(lst))::
        yield lst[len(lst) - i - 1], len(lst) - i - 1


```

---

## Part B: Racket / Tiny Lisp (Quiz 2)

For coding questions, use Tiny Lisp as defined in lectures and the notes. If you use any
functions not in Tiny Lisp, you must write those functions.

**B1.** Write a Tiny Lisp function called `(snoc x lst)` that returns a new list that is the same
as `lst`, but its last element is `x`. Assume `lst` is a list of 0 or more elements. Use only basic
Tiny Lisp functions and recursion (e.g. no folding).

| Expression | Evals to |
|---|---|
| `(snoc 5 '())` | `'(5)` |
| `(snoc 'x '(a b))` | `'(a b x)` |
| `(snoc '(1 2) '(a b c))` | `'(a b c (1 2))` |
| `(snoc '(t) '(t))` | `'(t (t))` |

```racket
(define (snoc x lst)
  (cond [(empty? lst) (cons x '())]
        [else (cons (first lst) (snoc x (rest lst)))]
        
        )

)



```

**B2.** Using basic Tiny Lisp, write the function `(take n lst)` that returns a new list with the
first `n` elements of `lst`. If `n` is 0 or less, it should return the empty list. If `n` is greater than the
length of `lst`, then all elements of `lst` should be returned.

| Expression | Evals to |
|---|---|
| `(take 3 '(a b c d))` | `'(a b c)` |
| `(take 3 '(a))` | `'(a)` |
| `(take -2 '(x y z))` | `'()` |
| `(take 0 '(x y))` | `'()` |

```racket

(define (take n lst)
  (cond [(<= n 0) '()]
        [(epmty? lst) '()]
        [else (cons (first lst)
                    (take (- n 1) 
                          (rest lst)) 
              
              )]
  
  )

)



```

**B3.** Recall that `(filter pred? L)` returns a new list consisting of the elements of `L` that
satisfy the predicate `pred?`. Implement `filter` using `foldr`, as shown, by writing `op` and
`init`:

```racket
(define (filter pred? L)
  (foldr (lambda (x acc)
                 (cond [(pred? (first L)) (cons (first L) acc)]
                       [else acc]
                       
                       )
          )
         
         '() 
         L))
```

| | |
|---|---|
| **op** | (lambda (x acc)
                 (cond [(pred? (first L)) (cons (first L) acc)]
                       [else acc]
                       
                       )
          ) |
| **init** | '() |

**B4.** Write a function `(comp3 f g h)` that returns the **composition** of functions `f`, `g`, and `h`.
Compose them so `h` is applied first, and then `g`, and then `f`. Assume `f`, `g`, and `h` all take a
single argument.

```racket
(define (comp3 f g h)
        (lambda (x)
                (f (g (h x)))    
        )
)


```

**B5.** Define a function called `(curry3 f)` that returns the **curried** version of function `f`.
Assume `f` is a non-curried function that takes three arguments.

```racket
(define (curry3 f)
        (lambda (x)
          (lambda (y)
            (lambda (z)
            (f x y z)
            )
          )
                

        )
        )

```

**B6.** Define a function called `c-comp3` that is a curried version of `comp3`. Use `curry3` and
`comp3` from above to make the definition as short and simple as possible.

```racket

(define c-comp3
(curry3 comps3)

)
```

---

## Part C: Haskell (Quiz 3)

For coding questions, use complete and correct Haskell.

**C1. (10 marks)** For each expression, write the **most general type signature**. You **don't** need
to write `::`, and don't worry about the `Foldable` type class (use list instead).

| Expression | Most general type signature |
|---|---|
| `head` | | [a] -> a
| `drop` | | Int -> [a] -> [a]
| `filter` | | (a -> Bool) -> [a] -> [a]
| `map` | | (a -> b) -> [a] -> [b]
| `map tail` | |[[a]] -> [[a]]
| `foldr` (for lists) | | () -> 
| `(==)` | |
| `sort` (sorts a list) | |
| `(.)` | |
| `head . tail` | |

**C2. (3 marks)** What do these expressions evaluate to? If the expression doesn't return a value
(e.g. due to an infinite loop), or it is somehow undefined, then write "error". The `length`
function returns the number of items in a list, and the `sum` function returns the sum of the
items in a list.

| Expression | What it evaluates to |
|---|---|
| `take 3 [1..]` | |
| `length [[0..], [5]]` | |
| `sum [1..]` | |

**C3. (8 marks)** Write a function called `insert x lst` that inserts the item `x` into the correct
location of the already-sorted list `lst`. Include its type signature, and make the type
signature as general as possible. Don't import any code, and don't use list
comprehensions.

For example:

```haskell
insert 3 [1,2,4,5]   -- evaluates to [1,2,3,4,5]
insert 9 []          -- evaluates to [9]
insert 'z' "bdwy"    -- evaluates to "bdwyz"
```

```haskell




```

**C4.** Write a function called `safeDiv x y` that calculates `div x y`, where `x` and `y` are both
`Int`s. `safeDiv x y` returns the result as a value of type `Maybe Int`. However, if `y` is 0,
then `Nothing` should be returned. For example, `safeDiv 12 3` returns `Just 4`, and
`safeDiv 12 0` returns `Nothing`.

Implement `safeDiv`, and include the type signature in your answer.

```haskell



```
