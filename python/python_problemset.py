"""
Python Problem Set: fill-in version of Python_problemset.md

HOW TO USE
  1. Fill in each stub below. Delete the `raise NotImplementedError` line
     and write your answer in its place.
  2. For the written questions, type your answer inside the triple-quoted string.
  3. Run the tests:
        python python_problemset.py          # test every question
        python python_problemset.py 4 11     # test only questions 4 and 11

  Status in the output:
     PASS  your answer passes the test
     FAIL  your answer ran but gave the wrong result (shows what went wrong)
     ERROR your answer raised an exception
     TODO  you haven't written it yet

Remember: treat this as a non-AI activity. Write the answers yourself!
"""

import time


# =============================================================================
# Question 1  (written)
# In your own words, explain to a beginning CMPT 120 student what a list
# comprehension is in Python. How is it related to mathematical set notation?
# =============================================================================

Q1_ANSWER = """

"""


# =============================================================================
# Question 2: list comprehensions
# Each function body should be a single `return [ ...comprehension... ]`.
# =============================================================================

def multiples_of_5():
    """All numbers from 1 to 100 that are multiples of 5: [5, 10, 15, ...]."""
    return [x for x in range(1,101) if x%5 == 0]


def remove_even_length(lst):
    """Remove all the strings of even length from lst."""
    return [x for x in lst if len(x)%2 == 1]


def shrink_toward_zero(lst):
    """Remove all 0s, add 1 to negatives, subtract 1 from positives.
    [0, 2, -2, 0, -3]  ->  [1, -1, -2]
    """
    return [x+1 if x < 0 else x-1 for x in lst if x != 0]


def four_bit_tuples():
    """All 4-bit tuples: [(0,0,0,0), (0,0,0,1), (0,0,1,0), ...]."""
    return [(a,b,c,d) for a in range(0,2)
                      for b in range(0,2)
                      for c in range(0,2)
                      for d in range(0,2)] # be-aware the upper bound of the range function is not inclusive


def distinct_triples(A, B, C):
    """All (a, b, c) with a from A, b from B, c from C, and a, b, c all different."""
    return [(a,b,c) for a in A
                      for b in B
                      for c in C
                      if a != b and b != c and a != c] 


def pythagorean_triples():
    """All (a, b, c) with a^2 + b^2 = c^2, 1 <= a < b < c <= 100.
    Starts [(3, 4, 5), (5, 12, 13), (6, 8, 10), ...]
    Ends   [..., (60, 80, 100), (65, 72, 97)]
    """
    return [(a,b,c) for a in range(1,101)
                    for b in range(1,101)
                    for c in range(1,101)
                    if a**2 + b**2 == c**2
                    and a < b < c ]


# =============================================================================
# Question 3  (written)
# In Python, what is the walrus operator? What is it used for? Give an example.
# =============================================================================

Q3_ANSWER = """

"""


# =============================================================================
# Question 4: zip
# =============================================================================

def my_zip2(A, B):
    """(a) Like zip(A, B) but returns a list of tuples. A and B are the same size."""
    return [(A[i], B[i]) for i in range(len(A))]


def dot_product(A, B):
    """(b) Use my_zip2 and sum. dot_product([1, 2, 3], [4, 5, 6]) == 32"""
    return sum([(x*y) for x,y in my_zip2(A,B)])


def my_zip(*lists): #flag
    """(c) Like zip for n >= 2 same-size lists; returns a list of tuples.
    Raise ValueError if fewer than 2 lists are given.
    """
    if len(lists) < 2:
        raise ValueError("...")
    return [(*(lst[i] for lst in lists),) for i in range(len(lists[0]))] # Note: valid syntax requires parentheses around the unpacked tuple


def add_lists(*lists):
    """(d) Use my_zip. Add the lists element-wise.
    add_lists([1, 2, 3], [4, 5, 6], [1, 1, 1]) == [6, 8, 10]
    """
    return [sum(x) for x in my_zip(*lists)]


# =============================================================================
# Question 5: make_numbered_list
#   make_numbered_list(['apple', 'banana', 'cherry']) returns
#   "1. apple\n2. banana\n3. cherry"
# =============================================================================

def make_numbered_list_loop(lst):
    """Version 1: use a loop and enumerate."""
    ret = ""
    for i, value in enumerate(lst):
        ret = ret + str(i+1) + ". " + value + "\n"

    return ret

def make_numbered_list_comp(lst): #flag
    """Version 2: use a list comprehension and enumerate."""
    raise NotImplementedError


def make_numbered_list_short(lst): #flag
    """Version 3: the body is a single return statement."""
    raise NotImplementedError 


# =============================================================================
# Question 6
# =============================================================================

def get_max(lst):
    """Use enumerate to return the largest value in lst (non-empty,
    all numbers or all strings).
    get_max([4, 8, 4, 1]) == 8,  get_max(['soap', 'cat', 'dog']) == 'soap'
    """
    max_value = lst[0]
    for i, value in enumerate(lst):
        if lst[i] > max_value:
            max_value = value
    return max_value

# =============================================================================
# Question 7  (written)
# In your own words, explain Python's iterator protocol. What methods are
# required? What happens when there is no more data to iterate over?
# =============================================================================

Q7_ANSWER = """

"""


# =============================================================================
# Question 8: an iterator class that goes over a string in reverse
#   for c in My_reversed('cat'): print(c)    ->  t, a, c
# =============================================================================

class My_reversed:
    def __init__(self, s):
        self.s = s
        self.index = len(s) - 1
    def __iter__(self):
        return self

    def __next__(self):
        if self.index < 0:
         raise StopIteration

        self.index = self.index - 1
        return self.s[self.index + 1]
        
        

# =============================================================================
# Question 9  (written)
# Explain to another programmer what it means that Python strings are
# iterable but not iterators.
# =============================================================================

Q9_ANSWER = """

"""


# =============================================================================
# Question 10: your own enumerate, as an iterator class (works with lists)
#   for i, v in My_enumerate(['a', 'b', 'c']): print(i, v)  ->  0 a / 1 b / 2 c
# =============================================================================

class My_enumerate:
    def __init__(self, lst):
        self.curr = 0
        self.len = len(lst)
        self.list = lst

    def __iter__(self):
        return self

    def __next__(self):
        if self.curr > len(self.list) - 1:
            raise StopIteration

        self.curr = self.curr + 1
        return (self.curr -1), self.list[self.curr-1] 

# =============================================================================
# Question 11: generator functions (use yield)
# =============================================================================

def my_range_gen(a, b):
    """Generate a, a + 1, ..., b - 1 (same as range(a, b))."""
    index = a
    while index < b:
        yield index
        index += 1


def my_zip2_gen(A, B):
    """Generate the pairs (A[i], B[i]) (same as zip(A, B)). A and B are the same length."""
    length = len(A)
    index = 0
    while index < length:
        yield (A[index], B[index])
        index += 1


# =============================================================================
# Question 12
# =============================================================================

def longer_than_gen(n, lst):
    """Generate the strings in lst that are longer than n."""
    length = len(lst)
    index = 0
    
    while index < length:
        if len(lst[index]) > n:
            yield lst[index]
        
        index += 1  # leave this line; it keeps the stub a generator. Delete it once you've written yours.


# =============================================================================
# Question 13
# =============================================================================

def lines_of_file_gen(filename): #flag
    """Generate (line_number, line) pairs for a text file, one at a time.
    Line numbers start at 0. Each line is yielded without its trailing newline.
    """
    raise NotImplementedError
    yield  # leave this line; it keeps the stub a generator. Delete it once you've written yours.


# =============================================================================
# Question 14: closures
#   good_score = make_bounds_checker(0, 100); good_score(50) -> True
# =============================================================================

def make_bounds_checker(min, max):
    """Return a closure that checks min <= value <= max."""
    def check(score):
        if min <= score <= max:
            return True
        else:
            return False

    return check


# =============================================================================
# Question 15  (written)
# Explain to another programmer what a Python decorator is. Give an example
# of how to use one.
# =============================================================================

Q15_ANSWER = """

"""


# =============================================================================
# Question 16: decorator
# =============================================================================

def always_return_str(func): #flag
    """Decorator: the decorated function always returns its result as a str."""
    def ret_str(*args, **kwargs):
        return str(func(*args, **kwargs))

    return ret_str


# =============================================================================
# Question 17: context manager
#   with LoggedTimer('timer.log') as t:
#       t.log("Starting sleep ...   ")
#       time.sleep(1)
#       t.log("Done sleeping!")
#
#   Console prints:  Logged to timer.log
#   timer.log contains:
#       Started at 3817326.148478291
#       Starting sleep ...
#       Done sleeping!
#       Stopped at 3817327.1535275
#       Elapsed: 1.005 seconds
#   Use __init__ to store the filename.
# =============================================================================

class LoggedTimer:
    def __init__(self, filename):
        raise NotImplementedError

    def __enter__(self):
        raise NotImplementedError

    def __exit__(self, exc_type, exc_value, traceback):
        raise NotImplementedError

    def log(self, message):
        raise NotImplementedError


# =============================================================================
# Question 18: use `match`
#   A: 90+, B: 80-89, C: 70-79, D: 50-69, F: 0-49
# =============================================================================

def classify_grade(score):
    match score:
        case _ if score >= 90:
            return "A"
        case _ if score >= 80:
            return "B"
        case _ if score >=70:
            return "C"
        case _ if score >= 50:
            return "D"
        case _:
            return "F"


# =============================================================================
# Question 19: use `match`
#   shape is a tuple: ("circle", r), ("rectangle", w, h), ("triangle", b, h),
#   ("square", s). Anything else returns "Unknown shape".
# =============================================================================

def calculate_area(shape):
    match shape:
        case ("circle", r ):
            return math.pi*(r**2)
        case ("rectangle", w, h):
            return w*h
        case ("triangle", b, h):
            return (b*h)/2
        case ("square", s):
            return s**2
        case _:
            return "Unknown shape"
        
        


# #############################################################################
#                 TESTS: you don't need to edit below this line
# #############################################################################

import ast
import inspect
import io
import math
import os
import re
import sys
import tempfile
import textwrap
import traceback
from contextlib import redirect_stdout


class _Fail(Exception):
    pass


def _eq(got, expected, what=""):
    if got != expected:
        label = f"{what}: " if what else ""
        raise _Fail(f"{label}expected {expected!r}, got {got!r}")


def _true(cond, msg):
    if not cond:
        raise _Fail(msg)


def _source(obj):
    return textwrap.dedent(inspect.getsource(obj))


def _uses_name(func, name):
    """True if the function's source mentions `name` (e.g. enumerate)."""
    tree = ast.parse(_source(func))
    return any(isinstance(n, ast.Name) and n.id == name for n in ast.walk(tree))


def _uses_match(func):
    tree = ast.parse(_source(func))
    return any(isinstance(n, ast.Match) for n in ast.walk(tree))


def _is_single_return(func):
    fn = ast.parse(_source(func)).body[0]
    body = fn.body
    if body and isinstance(body[0], ast.Expr) and isinstance(getattr(body[0], "value", None), ast.Constant) \
            and isinstance(body[0].value.value, str):
        body = body[1:]  # skip docstring
    return len(body) == 1 and isinstance(body[0], ast.Return)


def _written(answer):
    _true(answer.strip() != "", "no answer written yet")
    raise _Fail("__WRITTEN__")  # handled specially: shown as ANSWERED


# ---- Q2 ---------------------------------------------------------------------

def t2a():
    got = multiples_of_5()
    _eq(got[:3], [5, 10, 15], "first three")
    _eq(len(got), 20, "length")
    _eq(got[-1], 100, "last")

def t2b():
    _eq(remove_even_length(['a', 'bb', 'ccc', '', 'dddd', 'eeeee']), ['a', 'ccc', 'eeeee'])
    _eq(remove_even_length([]), [])

def t2c():
    _eq(shrink_toward_zero([0, 2, -2, 0, -3]), [1, -1, -2])
    _eq(shrink_toward_zero([0, 0]), [])
    _eq(shrink_toward_zero([1, -1, 5]), [0, 0, 4])

def t2d():
    got = four_bit_tuples()
    _eq(len(got), 16, "length")
    _eq(got[:3], [(0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 1, 0)], "first three")
    _eq(got[-1], (1, 1, 1, 1), "last")
    _true(len(set(got)) == 16, "contains duplicates")
    _true(all(isinstance(t, tuple) and len(t) == 4 and set(t) <= {0, 1} for t in got),
          "every item should be a 4-tuple of 0s and 1s")

def t2e():
    got = distinct_triples([1, 2], [2, 3], [1, 3])
    _eq(sorted(got), [(1, 2, 3), (2, 3, 1)])
    _eq(distinct_triples([1], [1], [1]), [])

def t2f():
    got = pythagorean_triples()
    _eq(got[:3], [(3, 4, 5), (5, 12, 13), (6, 8, 10)], "first three")
    _eq(got[-2:], [(60, 80, 100), (65, 72, 97)], "last two")
    for (a, b, c) in got:
        _true(a * a + b * b == c * c, f"{(a, b, c)} is not a solution")
        _true(1 <= a < b < c <= 100, f"{(a, b, c)} breaks 1 <= a < b < c <= 100")
    _eq(len(got), 52, "number of solutions")


# ---- Q4 ---------------------------------------------------------------------

def t4a():
    _eq(my_zip2([1, 2, 3], ['a', 'b', 'c']), [(1, 'a'), (2, 'b'), (3, 'c')])
    _eq(my_zip2([], []), [])

def t4b():
    _eq(dot_product([1, 2, 3], [4, 5, 6]), 32)
    _true(_uses_name(dot_product, "my_zip2"), "dot_product should use my_zip2")
    _true(_uses_name(dot_product, "sum"), "dot_product should use sum")
    _eq(dot_product([2], [-3]), -6)

def t4c():
    _eq(my_zip([1, 2], [3, 4]), [(1, 3), (2, 4)])
    _eq(my_zip([1, 2], [3, 4], [5, 6]), [(1, 3, 5), (2, 4, 6)])
    _eq(my_zip([1], [2], [3], [4]), [(1, 2, 3, 4)])
    for args in [(), ([1, 2],)]:
        try:
            my_zip(*args)
        except ValueError:
            pass
        else:
            raise _Fail(f"my_zip with {len(args)} list(s) should raise ValueError")

def t4d():
    _eq(add_lists([1, 2, 3], [4, 5, 6], [1, 1, 1]), [6, 8, 10])
    _true(_uses_name(add_lists, "my_zip"), "add_lists should use my_zip")
    _eq(add_lists([1, 2], [10, 20]), [11, 22])


# ---- Q5 ---------------------------------------------------------------------

_FRUIT = ['apple', 'banana', 'cherry']
_FRUIT_OUT = "1. apple\n2. banana\n3. cherry"

def _check_numbered(func):
    got = func(_FRUIT)
    _true(isinstance(got, str), f"should return a str, got {type(got).__name__}")
    _eq(got.rstrip("\n"), _FRUIT_OUT)

def t5_loop():
    _check_numbered(make_numbered_list_loop)
    _true(_uses_name(make_numbered_list_loop, "enumerate"), "should use enumerate")

def t5_comp():
    _check_numbered(make_numbered_list_comp)
    _true(_uses_name(make_numbered_list_comp, "enumerate"), "should use enumerate")
    tree = ast.parse(_source(make_numbered_list_comp))
    _true(any(isinstance(n, (ast.ListComp, ast.GeneratorExp)) for n in ast.walk(tree)),
          "should use a list comprehension")

def t5_short():
    _check_numbered(make_numbered_list_short)
    _true(_is_single_return(make_numbered_list_short), "body should be a single return statement")


# ---- Q6 ---------------------------------------------------------------------

def t6():
    _eq(get_max([4, 8, 4, 1]), 8)
    _true(_uses_name(get_max, "enumerate"), "should use enumerate")
    _eq(get_max(['soap', 'cat', 'dog']), 'soap')
    _eq(get_max([-5, -2, -9]), -2)
    _eq(get_max([7]), 7)


# ---- Q8 / Q10 ---------------------------------------------------------------

def _check_exhausted(it):
    try:
        next(it)
    except StopIteration:
        return
    raise _Fail("__next__ should raise StopIteration when there is no more data")

def t8():
    it = My_reversed('cat')
    _true(iter(it) is it, "__iter__ should return self")
    _eq(list(My_reversed('cat')), ['t', 'a', 'c'])
    _eq(list(My_reversed('')), [])
    it = My_reversed('ab')
    _eq([next(it), next(it)], ['b', 'a'], "calling next() directly")
    _check_exhausted(it)

def t10():
    it = My_enumerate(['a', 'b', 'c'])
    _true(iter(it) is it, "__iter__ should return self")
    _eq(list(My_enumerate(['a', 'b', 'c'])), [(0, 'a'), (1, 'b'), (2, 'c')])
    _eq(list(My_enumerate([])), [])
    it = My_enumerate(['x'])
    _eq(next(it), (0, 'x'), "calling next() directly")
    _check_exhausted(it)


# ---- Q11-13 -----------------------------------------------------------------

def _is_gen(func):
    _true(inspect.isgeneratorfunction(func), f"{func.__name__} should use yield")

def t11_range():
    _is_gen(my_range_gen)
    _eq(list(my_range_gen(2, 6)), [2, 3, 4, 5])
    _eq(list(my_range_gen(5, 5)), [])
    _eq(list(my_range_gen(-2, 1)), [-2, -1, 0])

def t11_zip():
    _is_gen(my_zip2_gen)
    _eq(list(my_zip2_gen([1, 2, 3], 'abc')), [(1, 'a'), (2, 'b'), (3, 'c')])
    _eq(list(my_zip2_gen([], [])), [])

def t12():
    _is_gen(longer_than_gen)
    pets = ['cat', 'hamster', 'dog', 'bird']
    _eq(list(longer_than_gen(3, pets)), ['hamster', 'bird'])
    _eq(list(longer_than_gen(10, pets)), [])

def t13():
    _is_gen(lines_of_file_gen)
    text = "Who's there?\nA broken pencil.\nA broken pencil who?\nNever mind. It's pointless.\n"
    with tempfile.TemporaryDirectory() as d:
        path = os.path.join(d, "joke.txt")
        with open(path, "w") as f:
            f.write(text)
        got = list(lines_of_file_gen(path))
    _eq(got, [(0, "Who's there?"), (1, "A broken pencil."),
              (2, "A broken pencil who?"), (3, "Never mind. It's pointless.")])


# ---- Q14 --------------------------------------------------------------------

def t14():
    good_score = make_bounds_checker(0, 100)
    _true(callable(good_score), "make_bounds_checker should return a function")
    _eq(good_score(50), True, "good_score(50)")
    _eq(good_score(101), False, "good_score(101)")
    _eq(good_score(0), True, "good_score(0)")
    _eq(good_score(100), True, "good_score(100)")
    is_teen = make_bounds_checker(13, 19)
    _eq(is_teen(15), True, "is_teen(15)")
    _eq(is_teen(12), False, "is_teen(12)")
    _eq(is_teen(20), False, "is_teen(20)")
    _true(good_score.__closure__ is not None, "the returned function should be a closure")


# ---- Q16 --------------------------------------------------------------------

def t16():
    @always_return_str
    def f(n):
        if n == 1:
            return 'one'
        elif n == 2:
            return 2
        elif n == 3:
            return [1, 2, 3]
        else:
            return ''

    for n, expected in [(1, 'one'), (2, '2'), (3, '[1, 2, 3]'), (4, '')]:
        got = f(n)
        _true(isinstance(got, str), f"f({n}) returned {type(got).__name__}, not str")
        _eq(got, expected, f"f({n})")

    @always_return_str
    def add(a, b=0):
        return a + b
    _eq(add(1, b=2), '3', "works with keyword arguments")


# ---- Q17 --------------------------------------------------------------------

def t17():
    with tempfile.TemporaryDirectory() as d:
        path = os.path.join(d, "timer.log")
        out = io.StringIO()
        with redirect_stdout(out):
            with LoggedTimer(path) as t:
                _true(t is not None, "__enter__ should return self so `as t` works")
                t.log("Starting sleep ...   ")
                time.sleep(0.2)
                t.log("Done sleeping!")
        _eq(out.getvalue().strip(), f"Logged to {path}", "console output")
        _true(os.path.exists(path), "log file was not created")
        with open(path) as f:
            lines = f.read().splitlines()

    _eq(len(lines), 5, f"number of lines in log file (got {lines!r})")
    _true(re.fullmatch(r"Started at \d+(\.\d+)?", lines[0]), f"line 1 should be 'Started at <time>', got {lines[0]!r}")
    _eq(lines[1], "Starting sleep ...   ", "line 2")
    _eq(lines[2], "Done sleeping!", "line 3")
    _true(re.fullmatch(r"Stopped at \d+(\.\d+)?", lines[3]), f"line 4 should be 'Stopped at <time>', got {lines[3]!r}")
    m = re.fullmatch(r"Elapsed: (\d+\.\d{3}) seconds", lines[4])
    _true(m, f"line 5 should look like 'Elapsed: 1.005 seconds', got {lines[4]!r}")
    _true(0.15 <= float(m.group(1)) <= 1.0, f"elapsed time looks wrong for a 0.2s sleep: {m.group(1)}")


# ---- Q18 / Q19 --------------------------------------------------------------

def t18():
    classify_grade(100)
    _true(_uses_match(classify_grade), "should use a match statement")
    cases = {100: 'A', 95: 'A', 90: 'A', 89: 'B', 80: 'B', 79: 'C', 70: 'C',
             69: 'D', 62: 'D', 50: 'D', 49: 'F', 48: 'F', 0: 'F'}
    for score, grade in cases.items():
        _eq(classify_grade(score), grade, f"classify_grade({score})")

def t19():
    got = calculate_area(("circle", 5))
    _true(_uses_match(calculate_area), "should use a match statement")
    _true(isinstance(got, (int, float)) and math.isclose(got, math.pi * 25),
          f"circle r=5: expected about 78.5398, got {got!r}")
    _eq(calculate_area(("rectangle", 4, 6)), 24, "rectangle 4x6")
    _eq(calculate_area(("triangle", 3, 8)), 12.0, "triangle b=3 h=8")
    _eq(calculate_area(("square", 7)), 49, "square 7")
    _eq(calculate_area(("hexagon", 4)), "Unknown shape", "hexagon")


# ---- runner -----------------------------------------------------------------

TESTS = {
    1:  [("written answer", lambda: _written(Q1_ANSWER))],
    2:  [("multiples_of_5", t2a), ("remove_even_length", t2b), ("shrink_toward_zero", t2c),
         ("four_bit_tuples", t2d), ("distinct_triples", t2e), ("pythagorean_triples", t2f)],
    3:  [("written answer", lambda: _written(Q3_ANSWER))],
    4:  [("a) my_zip2", t4a), ("b) dot_product", t4b), ("c) my_zip", t4c), ("d) add_lists", t4d)],
    5:  [("loop version", t5_loop), ("comprehension version", t5_comp), ("short version", t5_short)],
    6:  [("get_max", t6)],
    7:  [("written answer", lambda: _written(Q7_ANSWER))],
    8:  [("My_reversed", t8)],
    9:  [("written answer", lambda: _written(Q9_ANSWER))],
    10: [("My_enumerate", t10)],
    11: [("my_range_gen", t11_range), ("my_zip2_gen", t11_zip)],
    12: [("longer_than_gen", t12)],
    13: [("lines_of_file_gen", t13)],
    14: [("make_bounds_checker", t14)],
    15: [("written answer", lambda: _written(Q15_ANSWER))],
    16: [("always_return_str", t16)],
    17: [("LoggedTimer", t17)],
    18: [("classify_grade", t18)],
    19: [("calculate_area", t19)],
}


def _run_one(test):
    try:
        test()
        return "PASS", ""
    except NotImplementedError:
        return "TODO", ""
    except _Fail as e:
        if str(e) == "__WRITTEN__":
            return "ANSWERED", "(not auto-graded: compare with classmates)"
        if str(e) == "no answer written yet":
            return "TODO", ""
        return "FAIL", str(e)
    except Exception:
        tb = traceback.format_exc().strip().splitlines()
        return "ERROR", tb[-1]


def main(argv):
    wanted = [int(a) for a in argv] if argv else sorted(TESTS)
    counts = {}
    for q in wanted:
        if q not in TESTS:
            print(f"No question {q}")
            continue
        print(f"Question {q}")
        for label, test in TESTS[q]:
            status, detail = _run_one(test)
            counts[status] = counts.get(status, 0) + 1
            line = f"  {status:<8} {label}"
            if detail:
                line += f"\n             {detail}"
            print(line)
    print()
    print("Summary: " + ", ".join(f"{k} {v}" for k, v in sorted(counts.items())))


if __name__ == "__main__":
    main(sys.argv[1:])
