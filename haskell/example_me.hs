import Text.Parsec.Token (GenTokenParser(operator, natural))
import Distribution.Simple.Utils (xargs)
import Foreign.Marshal (fillBytes)
--import System.Console.Terminfo (Color(Green))
-- example.hs

-- returns the product of a list
-- e.g. myproduct [1,2,3] = 6
myproduct :: Num a => [a] -> a  -- type signature
myproduct []     = 1                -- rule 1 (base case)
myproduct (n:ns) = n * myproduct ns -- rule 2 (recursive case)

-- returns n! = 1 * 2 * ... * n
-- e.g. factorial 4 = 24

--factorial :: (Num a, Enum a) => a -> a -- Enum include others 
factorial :: Int -> Int -- Sufficient for quiz/exam unless for really specific type question
factorial n = myproduct [1..n]

-- returns the sum of a list
-- e.g. mysum [1,2,3] = 6

mysum []     = 0
mysum (n:ns) = n + mysum ns


-- returns the first element of a list
-- e.g. myhead [1,2,3] = 1
myhead :: [a] -> a
myhead []    = undefined
myhead (x:_) = x   -- _ is anonymous variable

-- returns all but the first element of a list
-- e.g. mytail [1,2,3] = [2,3]
mytail :: [a] -> [a]
mytail []     = undefined
mytail (_:xs) = xs


-- returns the last element of a list
-- e.g. mylast [1,2,3] = 3
mylast :: [a] -> a
mylast []     = undefined
mylast [x]    = x
mylast (_:xs) = mylast xs


-- returns the first and last element of a list
-- e.g. ends [1,2,3] = [1,3]
ends :: [a] -> [a]
ends []           = undefined
ends [x]          = [x, x]
ends (first:rest) = [first, mylast rest]
--ends xs  = [myhead xs, mylast xs]

-- returns the length of a list
-- e.g. mylength [1,2,3] = 3
mylength :: [a] -> Int
mylength []     = 0
mylength (x:xs) = 1 + mylength xs

-- returns the average of a list
-- e.g. average [1,2,3] = 2
--average :: [Int] -> Int
--average ns = mysum ns *  mylength ns

-- returns the reverse of a list
-- e.g. myreverse [1,2,3] = [3,2,1]
myreverse :: [a] -> [a]
myreverse []     = []
myreverse (x:xs) = myreverse xs ++ [x]

-- returns the lst with the last element removed
-- e.g. myinit [1,2,3] = [1,2]
myinit :: [a] -> [a]
myinit [] = undefined
myinit [x]    = []
myinit (x:xs) = x : myinit xs
-- myinit xs = reverse (mytail (reverse xs))

-- returns the middle elements of a list; the middle of the empty list is the
-- empty list 
-- e.g. middle [1,2,3,4,5] = [2,3,4]
middle :: [a] -> [a]
middle []     = []
middle (_:xs) = myinit xs

-- returns the the string + "s"; if the string ends in "s", returned unchanged; the
-- plural of the empty string is the empty string
-- e.g. pluralize "cat" = "cats", pluralize "cats" = "cats"
pluralize :: String -> String
pluralize "" = ""
pluralize s  = if mylast s == 's'
               then s
               else s ++ "s"

-- returns the sign of a number: "zero", "positive", or "negative"  
-- e.g. sign 0 = "zero", sign 1 = "positive", sign (-1) = "negative"
-- sign 0 = "zero"
-- sign x = if x < 0
--          then "negative"
--          else "positive"
sign :: (Num a, Ord a) => a -> String
sign n | n == 0    = "zero"  -- guarded equation
       | n > 0     = "positive"
       | otherwise = "negative"

myand :: Bool -> (Bool -> Bool)
myand True True   = True
myand False True  = False
myand True False  = False
myand False False = False


--What if you mixing int and float (allow in C and C++ and most of the programming language, unpredictable behavior in haskel)
--Can use special class Num that include both float and Int
-- :: is "has type"
-- f :: Num a => a -> b
-- every function of haskell is curried, (ie. for myand, it take one Bool and return a fucntion that takes another Bool, then return the result bool)

mult :: Int -> Int -> Int -> Int 
mult a b c = a * b * c

--fst
fst :: (a,b) -> a
fst (x,y) = x
snd :: (a,b) -> b
snd (x,y) = y

--take n lst
mytake :: Int -> [a] -> [a]
mytake n _      | n <= 0 = []
mytake _ []              = []
mytake n (x:xs)          = x : mytake (n - 1) xs

--drop n lst
--drop :: Int -> [a] -> [a]
mydrop :: Int -> [a] -> [a]
mydrop n xs | n <= 0 = xs
mydrop _ []          = []
mydrop n (_:xs)      = mydrop (n - 1) xs


--zip
--zip :: [a] -> [b] -> [(a,b)]

-- id x: identity function
id :: a -> a
id x = x


--lambda fucntion
inc :: Int -> Int
inc = \x -> x + 1
--       x     y    x+y
plus :: Int -> Int -> Int
plus = \x y -> x+y

--operator 
--f(f(x)) which mean take a and return a 


--twice function
twice :: (a -> a) -> a -> a
twice f x  = f(f x)

tail2 = twice mytail

--make adder
makeAdder :: Int -> Int -> Int
makeAdder n = (+ n)

adder = makeAdder 4

--filp 
--            f         x    y   retrun

--study this
myflip :: (a -> b -> c) ->b -> a -> c 
myflip f x y = f y x

--map
mymap _ [] = []
mymap f (x:xs) = f x : mymap f xs



insert :: Ord a => a -> [a] -> [a]
insert x [] = [x]
insert x (y:ys) | x < y = x : y : ys
                | otherwise = y : (insert x ys)

insertion_sort :: Ord a => [a] -> [a]
insertion_sort [] = []
insertion_sort (x:xs) = insert x (insertion_sort xs)

insertion_sort' :: Ord a => [a] -> [a]
insertion_sort' lst = foldr insert [] lst



--selection sort (pratice) quiz
--smallest lst x = 

selection_sort :: Ord a => [a] -> [a]
selection_sort [] = []





agree :: Eq b => (a -> b)->(a -> b) -> a -> Bool
agree f g x = (f x) == (g x)



--implement quick sort

quicksort :: Ord a => [a] -> [a]
quicksort [] = []
quicksort (pivot:rest) = (quicksort smalls) ++ [pivot] ++ (quicksort bigs) 
                     where smalls = filter (<=pivot) rest 
                           bigs   = filter (>pivot) rest 





--bit string
bits :: Int -> [String]
bits 0 = [[]]
bits n = map ('0':) bs ++ map ('1':) bs
       where bs = bits (n - 1)


-- range

range :: Int -> [Int]
range n = take n [0..] -- understand take function 


-- prime number

isPrime :: Int -> Bool
isPrime n = n > 1 && all nonDivisor candidates
              where nonDivisor d = n `mod` d /=0
                    leqSquare d = d * d <=n
                    candidates = takeWhile leqSquare [2..]



primes :: [Int]
primes = filter isPrime [2..]


type Predicate a = a -> Bool
remove_if :: Predicate a -> [a] -> [a]
remove_if pred lst = filter (not . pred) lst -- why (not . pred)

data Light = Red | Yellow | Green
 deriving (Eq, Show)


change :: Light -> Light
change Red = Green
change Yellow = Red
change Green = Yellow

data Shape = Circle Float | Rect Float Float
       deriving Show

area :: Shape -> Float
area (Circle r) = pi * r ^ 2
area (Rect w h ) = w * h

first :: [a]->a
first = head


-- Handle edge cases 
safeFirst :: [a] -> Maybe a 
safeFirst [] = Nothing
safeFirst (x:_) = Just x


safeMinimum :: Ord a => [a] -> Maybe a
safeMinimum [] = Nothing 
safeMinimum xs = Just (minimum xs)



add :: Maybe Int -> Maybe Int -> Maybe Int
add Nothing Nothing = Nothing
add Nothing (Just n) = Nothing
add (Just m) Nothing = Nothing
add (Just m) (Just n) = Just (m + n)

