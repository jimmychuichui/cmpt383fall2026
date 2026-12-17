# CMPT 383 Quiz Redo Exam: Solutions

Answer key for [quiz_redo_383_fall2026.md](quiz_redo_383_fall2026.md). The answers come from the
official solution PDFs:
[quiz1_383_fall2026_sol.pdf](quiz1_383_fall2026_sol.pdf),
[quiz2_Racket_fall2026_sol.pdf](quiz2_Racket_fall2026_sol.pdf) and
[quiz3_Haskell_383_fall2026_sol.pdf](quiz3_Haskell_383_fall2026_sol.pdf).

---

## Part A: Python (Quiz 1)

**A1.**

```python
[(a, b, c, d) for a in [0, 1]
              for b in [0, 1]
              for c in [0, 1]
              for d in [0, 1]]
```

**A2.**

```python
def transpose(matrix):
    return [list(row) for row in zip(*matrix)]
```

`zip(*matrix)` passes each row as a separate argument, so `zip` groups the first items of every row, then the second items, and so on. Each group is a tuple, so `list(row)` turns it back into a list.

**A3.** The object must have an `__iter__` method, a `__next__` method, and when the iteration is
complete it must raise `StopIteration`.

**A4.**

```python
def enumerate_rev(lst):
    n = len(lst)
    for i in range(n):
        yield lst[n - i - 1], n - i - 1
```

Check the index: when `i = 0`, it yields `lst[3], 3`, which is `('bag', 3)`. When `i = 3`, it yields `lst[0], 0`, which is `('cup', 0)`.

---

## Part B: Racket / Tiny Lisp (Quiz 2)

**B1.**

```racket
(define (snoc x L)
  (cond [(empty? L)
         (list x)]
        [else
         (cons (first L)
               (snoc x (rest L)))]))
```

**B2.**

```racket
(define (take n lst)
  (cond [(or (<= n 0) (empty? lst))
         '()]
        [else
         (cons (first lst)
               (take (- n 1)
                     (rest lst)))]))
```

**B3.**

```racket
(define (filter pred? L)
  (foldr (lambda (next acc)
           (cond [(pred? next)
                  (cons next acc)]
                 [else
                  acc]))
         '()
         L))
```

- **op:** `(lambda (next acc) (cond [(pred? next) (cons next acc)] [else acc]))`
- **init:** `'()`

**B4.**

```racket
(define (comp3 f g h)
  (lambda (x) (f (g (h x)))))
```

**B5.**

```racket
(define (curry3 f)
  (lambda (x)
    (lambda (y)
      (lambda (z)
        (f x y z)))))
```

**B6.**

```racket
(define c-comp3 (curry3 comp3))
```

---

## Part C: Haskell (Quiz 3)

**C1.**

| Expression | Most general type signature |
|---|---|
| `head` | `[a] -> a` |
| `drop` | `Int -> [a] -> [a]` |
| `filter` | `(a -> Bool) -> [a] -> [a]` |
| `map` | `(a -> b) -> [a] -> [b]` |
| `map tail` | `[[a]] -> [[a]]` |
| `foldr` (for lists) | `(a -> b -> b) -> b -> [a] -> b` |
| `(==)` | `Eq a => a -> a -> Bool` |
| `sort` | `Ord a => [a] -> [a]` |
| `(.)` | `(b -> c) -> (a -> b) -> a -> c` |
| `head . tail` | `[a] -> a` |

**C2.**

| Expression | What it evaluates to |
|---|---|
| `take 3 [1..]` | `[1,2,3]` |
| `length [[0..], [5]]` | `2` |
| `sum [1..]` | error |

`length` only counts the two outer items and never looks inside `[0..]`, so laziness lets it finish. `sum [1..]` has to add every item of an infinite list, so it never returns.

**C3.**

```haskell
insert :: Ord a => a -> [a] -> [a]
insert x [] = [x]
insert x (y:ys)
  | x <= y    = x : y : ys
  | otherwise = y : insert x ys
```

Alternate solutions:

```haskell
insert x ys = takeWhile (< x) ys ++ [x] ++ dropWhile (< x) ys
insert x ys = filter (< x) ys ++ [x] ++ filter (>= x) ys
```

**C4.**

```haskell
safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv x y = Just (div x y)   -- or (x `div` y)
```
