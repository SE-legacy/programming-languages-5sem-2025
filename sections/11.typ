== Бесконечные списки

`(+) 2` --- каррированная функция `x -> 2 + x`

Синтаксический сахар --- `(2+)`

`x -> x * 2` можно записать как `(*2)`. C + и - сложнее.

```hs
nat1 = 1 : map (1+) nat1
```

```hs
iterate f a = a : iterate f (f a)
nat2 = iterate (1+) 1
-- 1 : 2 : 3 : 4 : iterate (1+) 5
```

Перечислитель --- конструкция, возвращающая список.

`[3.1 .. 6] = [3.1, 4.1, 5.1]`
`[13, 15 .. 19] = [13, 15, 17]`
`[3..] = [3, 4, 5, ...]`

```hs
nat3 = [1..]

fact = 1 : zipWith (*) fact nat

fibb = 0 : 1 : zipWith (+) fibb (tail fibb)

sums l = zipWith (+) l sms
  where
    sms = sums l

myTake n l = takeIter n l []
  where
    takeIter 0 _ acc = reverse acc
    takeIter _ [] acc = reverse acc
    takeIter n (x : xs) acc = takeIter (n - 1) xs (x : acc)
```

```
ghci> take 5 (take 10000000 [1..])
[1,2,3,4,5] -- сразу
ghci> myTake 5 (myTake 10000000 [1..])
[1,2,3,4,5] -- пауза
```

Хвостовая рекурсия проигрывает в общении со СГНФ. Здесь `myTake` возращает `reverse`.

Функция композиции: `(.) :: (b -> c) -> (a -> b) -> (a -> c)`

\`\` --- сделать префиксную функцию инфиксной.

```
mod 25 7 => 4
25 `mod` 7 => 4
```
