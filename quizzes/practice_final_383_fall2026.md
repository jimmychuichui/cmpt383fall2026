# CMPT 383 Practice Final Exam

Fall 2026 (unofficial practice exam, modelled on the quizzes)

| | |
|---|---|
| **Duration** | 3 hours (suggested) |
| **Total** | 135 marks |
| **Coding questions** | **Python:** use correct Python. **Lisp:** use Tiny Lisp as defined in lectures and the notes; if you use any function not in Tiny Lisp, you must write it yourself. **Haskell:** use complete and correct Haskell, including type signatures when asked. |
| **Aids allowed** | Pencil or pen, and eraser. No notes, no papers, no books, no computers, no calculators, no cheat sheets, etc. |

The answer key is in [practice_final_383_fall2026_sol.md](practice_final_383_fall2026_sol.md).
Don't open it until you've finished!

| Part | Topic | Marks |
|---|---|---|
| A | Multiple choice (all languages) | 12 |
| B | Python | 31 |
| C | Lisp (Tiny Lisp / Racket) | 44 |
| D | Haskell | 48 |

---

## Part A: Multiple Choice (12 marks, 1 mark each)

Circle the **one** best answer.

**A1.** What happens when you call a Python generator function, e.g. `g = gen()`?

- (a) The whole body of `gen` runs immediately and its yielded values are stored in a list
- (b) It returns an iterator; the body doesn't run until `next(g)` is called, and then it runs until the next `yield`
- (c) It raises `StopIteration` unless `gen` defines `__iter__` and `__next__`
- (d) It returns the first yielded value

Ans: A

**A2.** What does this code do?

```python
def make_counter():
    n = 0
    def counter():
        n += 1
        return n
    return counter

c = make_counter()
print(c())
```

- (a) prints `1`
- (b) prints `0`
- (c) raises an error, because `n` is treated as a local variable of `counter`
- (d) prints `None`

Ans: A

**A3.** After running `it = iter([1, 2])`, `next(it)`, and `next(it)`, what does a third `next(it)` do?

- (a) returns `None`
- (b) returns `1` (starts over)
- (c) returns `2` again
- (d) raises `StopIteration`

Ans: D

**A4.** In Python, writing `@timed` above `def f(): ...` is equivalent to:

- (a) `f = timed(f)`
- (b) `timed = f(timed)`
- (c) `f = timed()`
- (d) `f = f(timed)`

Ans: A

**A5.** Which of these is **not** part of Tiny Lisp?

- (a) `cond`
- (b) `let*`
- (c) `if`
- (d) `lambda`
Ans: C

**A6.** Which Racket expression evaluates to `'(a b c)`?

- (a) `(list 'a '(b c))`
- (b) `(cons '(a) '(b c))`
- (c) `(append '(a) '(b c))`
- (d) `(list '(a) 'b 'c)`

Ans: C

**A7.** Let `M` be the M combinator, `(define (M x) (x x))`. What happens when `(M M)` is evaluated?

- (a) it returns the function `M`
- (b) it raises "application: not a procedure"
- (c) it runs forever (infinite loop)
- (d) it returns `#f`

Ans: C

**A8.** What is the type of `fmap`?

- (a) `(a -> b) -> [a] -> [b]`
- (b) `Functor f => (a -> b) -> f a -> f b`
- (c) `Functor f => f a -> (a -> b) -> b`
- (d) `Functor f => (f a -> f b) -> a -> b`

**A9.** What does `fmap (+1) Nothing` evaluate to?

- (a) `Just 1`
- (b) `Nothing`
- (c) `Just Nothing`
- (d) an error


Ans a9 and a10: i fogot what is fmap but base on my understanding of basic map I will guess a9 as B and a10 as B

**A10.** When a QuickCheck test fails, QuickCheck reports that it did some "shrinks". What is **shrinking**?

- (a) Reducing the number of tests run so the test finishes faster
- (b) Simplifying the failing input into a smaller input that still makes the property fail
- (c) Removing properties that always pass
- (d) Converting a `Property` into a `Bool`

Ans: B

**A11.** Inside an `IO` do-block, why do we write `let n = read s :: Int` instead of `n <- read s :: Int`?

- (a) `read` can only be used with `let`
- (b) `<-` only works on values of type `IO ...` (a monadic value), and `read s :: Int` is a plain `Int`
- (c) `let` makes `n` mutable
- (d) There is no difference; both work
Ans: B

**A12.** Consider this instance:

```haskell
data Pair a = Pair a a

instance Functor Pair where
  fmap f (Pair x y) = Pair (f y) (f x)
```

Which statement is true?

- (a) It is a correct `Functor` instance
- (b) It doesn't compile
- (c) It compiles, but breaks the functor law `fmap id = id`
- (d) It compiles and obeys `fmap id = id`

Ans: again i fogot what is fmap

---

## Part B: Python (31 marks)

**B1. (6 marks)** Write what each expression evaluates to.

| Expression | What it evaluates to |
|---|---|
| `[x * y for x in range(1, 4) for y in range(x)]` | | Ans: [0, 0, 2, 0, 0, 3, 6]
| `list(zip("abc", [1, 2]))` | | Ans: [("a", 1), ("b", 2)]
| `[n for n in range(10) if n % 3 == 0 if n % 2 == 1]` | | [3,9]
| `list(zip(*[(1, 'a'), (2, 'b'), (3, 'c')]))` | | [(1 ,2 ,3), ('a', 'b', 'c')]
| `[(i, c) for i, c in enumerate("hey") if c != 'e']` | |
| `[y for x in [1, 2, 3, 4] if (y := x * x) > 5]` | |

**B2. (4 marks)** Write a function `pairs(n)` whose body is a **single `return` of a list
comprehension**. It returns all tuples `(a, b)` where `1 <= a < b <= n` and `a + b` is even.

```python
>>> pairs(4)
[(1, 3), (2, 4)]
>>> pairs(1)
[]
```

def pairs(n)
    return 

**B3. (6 marks)**

a) (4 marks) Write a class `Countdown` that follows Python's **iterator protocol**, so that
`Countdown(n)` iterates over `n, n-1, ..., 1`:

```python
>>> list(Countdown(3))
[3, 2, 1]
>>> list(Countdown(0))
[]
```

b) (2 marks) Write a **generator** function `countdown(n)` that produces the same values as
`Countdown(n)`.

**B4. (6 marks)**

a) (3 marks) What does this print? Write each line of output exactly.

```python
def gen():
    print("A")
    yield 1
    print("B")
    yield 2
    print("C")

g = gen()
print("start")
print(next(g))
print(next(g))
```

b) (3 marks) Write a generator `running_total(nums)` that yields the running sums of `nums`.

```python
>>> list(running_total([3, 1, 4]))
[3, 4, 8]
>>> list(running_total([]))
[]
```

**B5. (5 marks)**

a) (3 marks) Using a **closure**, write `make_accumulator()` that returns a function
`add(x)`. Each call to `add` adds `x` to a running total and returns the new total.

```python
>>> acc = make_accumulator()
>>> acc(5)
5
>>> acc(10)
15
>>> acc(-3)
12
```
```python
def make_accumulator():
    n = 0
    def add(x):
        nonlocal n
        n = n+x
        return n 
    return add
```

b) (2 marks) What does this print?

```python
def make_pair():
    n = 10
    def get():
        return n
    def double():
        nonlocal n
        n *= 2
    return get, double

get1, double1 = make_pair()
get2, double2 = make_pair()
double1()
double1()
double2()
print(get1(), get2())
```

**B6. (4 marks)**

a) (2 marks) In one or two sentences, what is a **decorator** in Python, and why might you
use one?

b) (2 marks) What does this print?

```python
def announce(f):
    def wrapper(x):
        print("calling", f.__name__)
        result = f(x)
        print("done")
        return result
    return wrapper

@announce
def square(x):
    return x * x

print(square(3))
```

---

## Part C: Lisp (44 marks)

For coding questions, use **Tiny Lisp**. Recall Tiny Lisp has only: `quote cond else let let*
define lambda and or`, `+ - * / < > <= >= =`, `sqrt sin cos`, `not error`, `equal? symbol?
number? boolean? list? pair? even? odd?`, and `cons list first rest empty?`. If you use any
other function, you must write it yourself.

In this part, `fold-right` is as defined in the notes:

```lisp
(define (fold-right op init lst)
  (cond [(empty? lst) init]
        [else (op (first lst)
                  (fold-right op init (rest lst)))]))
```

**C1. (10 marks)** For each **Racket** expression, write what it evaluates to. If it doesn't
evaluate to anything, write "error". Make sure all parentheses are correct. `M`, `I`, and `K`
are the combinators from the notes.

| Expression | What it evaluates to |
|---|---|
| `(cons '(a) '(b c))` | | ((a) b c)
| `(list 'a '(b) '())` | | (a (b) ())
| `(rest (first '((1 2) (3 4))))` | | (2)
| `((lambda (x y) (cons y x)) '(a) 'b)` | | (b a)
| `(let ([x 2]) (let ([x 5] [y x]) (+ x y)))` | |
| `(let* ([x 2] [y (* x 3)]) (list x y))` | |
| `(fold-right (lambda (next acc) (+ 1 acc)) 0 '(a (b c) d))` | | 3
| `(filter list? '(a (b) () 3))` | | ((b) ())
| `(((K I) 'a) 'b)` | | 'b'
| `(M (K 'hi))` | |

**C2. (5 marks)** Write a Tiny Lisp function `(interleave A B)` that returns a list that
alternates elements from `A` and `B`, starting with `A`. When one list runs out, the rest of
the other list is added at the end.

| Expression | Evals to |
|---|---|
| `(interleave '(1 2 3) '(a b))` | `'(1 a 2 b 3)` |
| `(interleave '() '(x y))` | `'(x y)` |
| `(interleave '(a b) '())` | `'(a b)` |
| `(interleave '(1 2) '(a b c d))` | `'(1 a 2 b c d)` |

(define (interleave-accu A B accu) 
    (cond [(and (empty? A) (empty? B)) '()])

)

(define (interleave A B) 
    (interleave-accu A B '()) 

)


**C3. (6 marks)** Write a Tiny Lisp function `(deep-count x lst)` that returns the number of
times the symbol `x` appears **anywhere** in `lst`, including inside nested lists.

(define (deep-count x lst)
    (cond [(empty? lst) 0]
          [(list? (first lst)) (+ (deep-count x (first lst)) (deep-count x (rest lst)))]
          [(equal? (first lst) x) (+ 1 (deep-count x (rest lst)))]
          [else (+ 0 (deep-count x (rest lst))) ]
          )

)

| Expression | Evals to |
|---|---|
| `(deep-count 'a '(a (b a) ((a)) c))` | `3` |
| `(deep-count 'z '())` | `0` |
| `(deep-count 'a '(() (b)))` | `0` |

**C4. (6 marks)**

a) (3 marks) Implement `append` using `fold-right`, by filling in `op` and `init`.
`A` and `B` are **both lists**, and `(my-append A B)` returns all the elements of `A`
followed by all the elements of `B`:

```lisp
(define (my-append A B)
  (fold-right op init A))

> (my-append '(1 2) '(3 4))
'(1 2 3 4)
> (my-append '() '(x))
'(x)
```

| | |
|---|---|
| `op` | |
cons

| `init` | |
(cons B '())

b) (3 marks) Write `(count-if pred? lst)`, which returns how many top-level elements of `lst`
satisfy `pred?`. The body must be a **single call to `fold-right`**.

```lisp
> (count-if even? '(1 2 3 4 6))
3
> (count-if symbol? '(a 1 (b) c))
2
```

**C5. (4 marks)**

a) (2 marks) Write `(flip f)`, which takes a 2-argument function `f` and returns a 2-argument
function that calls `f` with its arguments swapped.

```lisp
> ((flip cons) '(b) 'a)
'(a b)
> ((flip -) 1 10)
9
```
(define (flip f)
(lambda (x y) (f y x)   )
)



b) (2 marks) Write `(uncurry2 f)`, which takes a **curried** function `f` of two arguments
and returns the equivalent regular 2-argument function.

```lisp
> ((uncurry2 (lambda (x) (lambda (y) (- x y)))) 10 3)
7
```

(define (uncurry2 f)
 (lambda (x y) ((f x) y))
)


**C6. (13 marks) Symbolic propositional logic.** Recall the propositional expressions from the
notes:

- `t` and `f` (the literals true and false)
- `(not e)`
- `(e1 and e2)`, `(e1 or e2)`, `(e1 implies e2)`

You may assume these helper functions are already defined: `second`, `third`, `is-literal?`,
`is-not?`, `is-and?`, `is-or?`, `is-implies?`. You may also assume every expression passed to
your functions is valid.

a) (4 marks) Write `(count-ops e)`, which returns the number of operators (`not`, `and`, `or`,
`implies`) in `e`.

```lisp
> (count-ops '((not t) and (f or t)))
3
> (count-ops 't)
0
> (count-ops '(not (not f)))
2
```

b) (5 marks) Write `(remove-implies e)`, which returns an equivalent expression where every
`(p implies q)` is rewritten as `((not p) or q)`. It must work at every level of the
expression. Variables like `p` and `q` can be any symbol.

```lisp
> (remove-implies '(t implies (f implies t)))
'((not t) or ((not f) or t))
> (remove-implies '((p implies q) and (not r)))
'(((not p) or q) and (not r))
```

c) (4 marks) Using `eval-prop`, `to-nand`, and `simplify` as defined in the notes, write what
each expression evaluates to.

| Expression | What it evaluates to |
|---|---|
| `(eval-prop '(t and (not t)))` | |
| `(eval-prop '((t implies f) or (not f)))` | |
| `(to-nand '(not p))` | |
| `(simplify '(not (not (not t))))` | |

---

## Part D: Haskell (48 marks)

**D1. (10 marks)** For each expression, write the **most general type signature**. You don't
need to write `::`, and don't worry about the `Foldable` type class (use lists instead).

| Expression | Most general type signature |
|---|---|
| `tail` | | [a] -> [a]
| `zip` | |  [a] -> [b] -> [(a, b)]
| `fmap` | |  Functor f => (a -> b) -> f a -> f b  
| `fmap (+1)` | | Functor f, Num a => f a -> f a
| `($)` | |
| `getLine` | | IO String
| `putStrLn` | | String -> IO ()
| `map (\x -> (x, x))` | |
| `\n -> \x -> x + n` | |
| `sum . map length` | | [[a]] -> [Int] -> Int

**D2. (6 marks)** What does each expression evaluate to? If it doesn't return a value, write
"error".

| Expression | What it evaluates to |
|---|---|
| `fmap (*2) (Just 5)` | |  Just 10
| `fmap length ["hi", "cat"]` | | [2, 3]
| `fmap (fmap (+1)) [Just 1, Nothing]` | |[Just 2, Nothing]
| `Just 4 >>= (\x -> if x > 3 then Just (x * 10) else Nothing)` | |
| `[1,2,3] >>= \x -> [x, -x]` | |
| `head $ tail $ map (*3) [1..]` | |

**D3. (7 marks)** Here is a binary tree where values are stored in the nodes:

```haskell
data Tree a = Leaf | Node (Tree a) a (Tree a) deriving Show
```

a) (4 marks) Write a `Functor` instance for `Tree` so that `fmap` applies a function to every
value in the tree.

instane 

b) (1 mark) Using your instance, what does `fmap show (Node Leaf 3 Leaf)` evaluate to?

c) (2 marks) State the two **functor laws**.

**D4. (10 marks)**

a) (5 marks) Write the function `sumInputs :: Int -> IO Int` using a **do-block**.
`sumInputs n` reads `n` lines from the user, each holding one integer, and returns their
sum. It is used like this:

```haskell
main :: IO ()
main = do
  putStrLn "How many numbers?"
  ns <- getLine
  total <- sumInputs (read ns)
  putStrLn ("Total: " ++ show total)
```

b) (3 marks) Using this function from the Haskell quiz:

```haskell
safeDiv :: Int -> Int -> Maybe Int
safeDiv _ 0 = Nothing
safeDiv x y = Just (div x y)
```

write `calc :: Int -> Int -> Int -> Maybe Int` **using do-notation**. `calc a b c` computes
`(a div b) div c`, and returns `Nothing` if either division is by 0.

```haskell
calc 100 5 2   -- Just 10
calc 100 0 2   -- Nothing
calc 100 5 0   -- Nothing
```

c) (2 marks) Rewrite `calc` **without** do-notation, using `>>=` and a lambda.

**D5. (7 marks)** QuickCheck. Suppose `myReverse :: [a] -> [a]` is supposed to work like
the standard `reverse` function.

a) (4 marks) Write **two** different QuickCheck properties for `myReverse`, including their
type signatures. Use `[Int]` lists.

b) (3 marks) Someone writes this property:

```haskell
prop_bad :: [Int] -> Bool
prop_bad xs = head (myReverse xs) == last xs
```

QuickCheck reports a failure even though `myReverse` is correct. What input makes it fail,
and why? Rewrite the property so it is correct.

**D6. (8 marks)**

a) (5 marks) Write `compress`, which removes **consecutive** duplicate elements from a list.
Include the most general type signature. Don't import anything.

```haskell
compress "aaabccaa"  -- "abca"
compress [1,1,1]     -- [1]
compress []          -- []
```

b) (3 marks) Write `applyAll :: [a -> a] -> a -> a`, which applies a list of functions to a
value, right-most function first:

```haskell
applyAll [(+1), (*2)] 5   -- (+1) ((*2) 5) = 11
applyAll [] 7             -- 7
```
