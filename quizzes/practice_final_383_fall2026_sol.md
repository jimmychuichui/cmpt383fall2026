# CMPT 383 Practice Final Exam: Solutions

Answer key for [practice_final_383_fall2026.md](practice_final_383_fall2026.md). Every
answer below was checked by running it in Python 3.12, Racket 9.3 (`#lang tiny-lisp` for
the code-writing answers), or GHC 9.10. The QuickCheck properties were checked on sample
lists, because QuickCheck isn't installed here.

---

## Part A: Multiple Choice

| Q | Answer | Why |
|---|---|---|
| A1 | **(b)** | Calling a generator function returns an iterator. Each `next` runs the body until the next `yield`. |
| A2 | **(c)** | `n += 1` assigns to `n`, so Python treats `n` as local to `counter`, which raises `UnboundLocalError`. It needs `nonlocal n`. |
| A3 | **(d)** | An exhausted iterator raises `StopIteration` (part of the iterator protocol). |
| A4 | **(a)** | `@timed` is shorthand for `f = timed(f)`. |
| A5 | **(c)** | Tiny Lisp has no `if`. Use `cond`. |
| A6 | **(c)** | `append` joins lists. (a) gives `'(a (b c))`, (b) gives `'((a) b c)`, and (d) gives `'((a) b c)`. |
| A7 | **(c)** | `(M M)` becomes `(M M)` again, forever. |
| A8 | **(b)** | `fmap :: Functor f => (a -> b) -> f a -> f b` |
| A9 | **(b)** | Mapping over `Nothing` gives `Nothing`. |
| A10 | **(b)** | Shrinking simplifies a failing input into a smaller one that still fails, e.g. `[3,3]`. |
| A11 | **(b)** | `<-` extracts a value from an `IO` action. `read s :: Int` is a plain `Int`, so use `let`. |
| A12 | **(c)** | `fmap id (Pair 1 2) = Pair 2 1`, but `id (Pair 1 2) = Pair 1 2`. (It also breaks law 2.) |

---

## Part B: Python

### B1

| Expression | Evaluates to |
|---|---|
| `[x * y for x in range(1, 4) for y in range(x)]` | `[0, 0, 2, 0, 3, 6]` |
| `list(zip("abc", [1, 2]))` | `[('a', 1), ('b', 2)]` (zip stops at the shorter input) |
| `[n for n in range(10) if n % 3 == 0 if n % 2 == 1]` | `[3, 9]` |
| `list(zip(*[(1, 'a'), (2, 'b'), (3, 'c')]))` | `[(1, 2, 3), ('a', 'b', 'c')]` |
| `[(i, c) for i, c in enumerate("hey") if c != 'e']` | `[(0, 'h'), (2, 'y')]` |
| `[y for x in [1, 2, 3, 4] if (y := x * x) > 5]` | `[9, 16]` |

### B2

```python
def pairs(n):
    return [(a, b) for a in range(1, n + 1)
                   for b in range(a + 1, n + 1)
                   if (a + b) % 2 == 0]
```

### B3

a)

```python
class Countdown:
    def __init__(self, n):
        self.n = n

    def __iter__(self):
        return self

    def __next__(self):
        if self.n <= 0:
            raise StopIteration
        result = self.n
        self.n -= 1
        return result
```

Marking: `__iter__` returns `self`, `__next__` returns the next value, and `StopIteration` is
raised at the end.

b)

```python
def countdown(n):
    while n > 0:
        yield n
        n -= 1
```

### B4

a)

```
start
A
1
B
2
```

`"C"` is **not** printed: nothing calls `next` a third time, so the body never resumes after
the second `yield`.

b)

```python
def running_total(nums):
    total = 0
    for x in nums:
        total += x
        yield total
```

### B5

a)

```python
def make_accumulator():
    total = 0
    def add(x):
        nonlocal total
        total += x
        return total
    return add
```

`nonlocal` is required because `add` modifies `total` (see A2).

b)

```
40 20
```

Each call to `make_pair` creates its **own** `n`. `get1`/`double1` share one `n`
(10 → 20 → 40), and `get2`/`double2` share another (10 → 20).

### B6

a) A decorator is a function that takes a function and returns a new function (usually a
closure) that wraps it with extra behaviour. `@dec` above `def f` means `f = dec(f)`. You use
one to add behaviour such as timing, logging, or checking to many functions without changing
their code.

b)

```
calling square
done
9
```

---

## Part C: Lisp

### C1

| Expression | Evaluates to |
|---|---|
| `(cons '(a) '(b c))` | `'((a) b c)` |
| `(list 'a '(b) '())` | `'(a (b) ())` |
| `(rest (first '((1 2) (3 4))))` | `'(2)` |
| `((lambda (x y) (cons y x)) '(a) 'b)` | `'(b a)` |
| `(let ([x 2]) (let ([x 5] [y x]) (+ x y)))` | `7`: in a plain `let`, `y` sees the **outer** `x` (2), so 5 + 2 |
| `(let* ([x 2] [y (* x 3)]) (list x y))` | `'(2 6)` |
| `(fold-right (lambda (next acc) (+ 1 acc)) 0 '(a (b c) d))` | `3` (it counts top-level elements) |
| `(filter list? '(a (b) () 3))` | `'((b) ())`: `'()` is a list |
| `(((K I) 'a) 'b)` | `'b`: `(K I)` ignores `'a` and returns `I`, then `(I 'b)` |
| `(M (K 'hi))` | `'hi`: `((K 'hi) (K 'hi))` returns `'hi` |

### C2

```lisp
(define (interleave A B)
  (cond [(empty? A) B]
        [else (cons (first A)
                    (interleave B (rest A)))]))
```

Swapping `A` and `B` in the recursive call is what makes the elements alternate.

### C3

```lisp
(define (deep-count x lst)
  (cond [(empty? lst) 0]
        [(list? (first lst))
         (+ (deep-count x (first lst))
            (deep-count x (rest lst)))]
        [(equal? x (first lst))
         (+ 1 (deep-count x (rest lst)))]
        [else (deep-count x (rest lst))]))
```

### C4

a)

| | |
|---|---|
| `op` | `cons` |
| `init` | `B` |

```lisp
(define (my-append A B)
  (fold-right cons B A))
```

b)

```lisp
(define (count-if pred? lst)
  (fold-right (lambda (next acc)
                (cond [(pred? next) (+ 1 acc)]
                      [else acc]))
              0
              lst))
```

### C5

a)

```lisp
(define (flip f)
  (lambda (x y) (f y x)))
```

b)

```lisp
(define (uncurry2 f)
  (lambda (x y) ((f x) y)))
```

### C6

a)

```lisp
(define (count-ops e)
  (cond [(is-literal? e) 0]
        [(is-not? e) (+ 1 (count-ops (second e)))]
        [else ;; (p and q), (p or q), (p implies q)
         (+ 1 (count-ops (first e)) (count-ops (third e)))]))
```

b)

```lisp
(define (remove-implies e)
  (cond [(symbol? e) e]
        [(is-not? e)
         (list 'not (remove-implies (second e)))]
        [(is-implies? e) ;; (p implies q) ==> ((not p) or q)
         (list (list 'not (remove-implies (first e)))
               'or
               (remove-implies (third e)))]
        [else ;; (p and q), (p or q): keep the operator, recurse on both sides
         (list (remove-implies (first e))
               (second e)
               (remove-implies (third e)))]))
```

c)

| Expression | Evaluates to |
|---|---|
| `(eval-prop '(t and (not t)))` | `'f` |
| `(eval-prop '((t implies f) or (not f)))` | `'t`: `(t implies f)` is false, but `(not f)` is true |
| `(to-nand '(not p))` | `'(p nand p)` |
| `(simplify '(not (not (not t))))` | `'(not t)` |

---

## Part D: Haskell

### D1

| Expression | Most general type signature |
|---|---|
| `tail` | `[a] -> [a]` |
| `zip` | `[a] -> [b] -> [(a, b)]` |
| `fmap` | `Functor f => (a -> b) -> f a -> f b` |
| `fmap (+1)` | `(Functor f, Num b) => f b -> f b` |
| `($)` | `(a -> b) -> a -> b` |
| `getLine` | `IO String` |
| `putStrLn` | `String -> IO ()` |
| `map (\x -> (x, x))` | `[a] -> [(a, a)]` |
| `\n -> \x -> x + n` | `Num a => a -> a -> a` (a curried adder that is also a closure over `n`) |
| `sum . map length` | `[[a]] -> Int` |

### D2

| Expression | Evaluates to |
|---|---|
| `fmap (*2) (Just 5)` | `Just 10` |
| `fmap length ["hi", "cat"]` | `[2,3]` |
| `fmap (fmap (+1)) [Just 1, Nothing]` | `[Just 2,Nothing]` |
| `Just 4 >>= (\x -> if x > 3 then Just (x * 10) else Nothing)` | `Just 40` |
| `[1,2,3] >>= \x -> [x, -x]` | `[1,-1,2,-2,3,-3]` |
| `head $ tail $ map (*3) [1..]` | `6` (laziness: only the first two elements are computed) |

### D3

a)

```haskell
instance Functor Tree where
-- fmap :: (a -> b) -> Tree a -> Tree b
   fmap _ Leaf         = Leaf
   fmap f (Node l x r) = Node (fmap f l) (f x) (fmap f r)
```

b) `Node Leaf "3" Leaf`

c)

```haskell
fmap id      = id                    -- law 1
fmap (g . h) = (fmap g) . (fmap h)   -- law 2
```

### D4

a)

```haskell
sumInputs :: Int -> IO Int
sumInputs 0 = return 0
sumInputs n = do
  s <- getLine
  let x = read s :: Int
  rest <- sumInputs (n - 1)
  return (x + rest)
```

Points to watch: use `<-` for `getLine` and for the recursive `IO Int` call, but `let` for
`read`. Use `return` to wrap the final `Int` as an `IO Int`.

b)

```haskell
calc :: Int -> Int -> Int -> Maybe Int
calc a b c = do
  x <- safeDiv a b
  y <- safeDiv x c
  return y
```

(The last two lines can also be just `safeDiv x c`.)

c)

```haskell
calc a b c = safeDiv a b >>= \x -> safeDiv x c
```

### D5

a) Any two of these (or similar):

```haskell
-- reversing twice gives back the original list
prop_rev1 :: [Int] -> Bool
prop_rev1 xs = myReverse (myReverse xs) == xs

-- reversing doesn't change the length
prop_rev2 :: [Int] -> Bool
prop_rev2 xs = length (myReverse xs) == length xs

-- reverse distributes over ++ (with the order swapped)
prop_rev3 :: [Int] -> [Int] -> Bool
prop_rev3 xs ys = myReverse (xs ++ ys) == myReverse ys ++ myReverse xs
```

b) It fails on the **empty list `[]`**. QuickCheck generates `[]`, and `head []` (and
`last []`) raise an error. The property only makes sense for non-empty lists. There are two
ways to fix it:

```haskell
-- fix 1: conditional property with ==>  (return type becomes Property)
prop_head1 :: [Int] -> Property
prop_head1 xs = xs /= [] ==> head (myReverse xs) == last xs

-- fix 2: only generate non-empty lists
prop_head2 :: NonEmptyList Int -> Bool
prop_head2 (NonEmpty xs) = head (myReverse xs) == last xs
```

### D6

a)

```haskell
compress :: Eq a => [a] -> [a]
compress []  = []
compress [x] = [x]
compress (x:y:ys)
  | x == y    = compress (y:ys)
  | otherwise = x : compress (y:ys)
```

`Eq a` is needed because of `==`. `Ord` isn't needed.

b)

```haskell
applyAll :: [a -> a] -> a -> a
applyAll fs x = foldr ($) x fs

-- or recursively:
applyAll []     x = x
applyAll (f:fs) x = f (applyAll fs x)

-- or: applyAll fs = foldr (.) id fs
```
