== Haskell

Язык Haskell очень похож на SML, но по умолчанию использует ленивые вычисления.

Интерпретаторы:

- Hugs
- GHC --- полный интерпретатор, много весит

SML:
```sml
fun myMax (l : int list) : int option =
  if null l then NONE
  else
    let
      val tailMax = myMax (tl l)
      val h = hd l
    in
      if isSome tailMax then
        if h > valOf tailMax then SOME h
        else tailMax
      else SOME h
    end
```

Haskell:
```hs
myMax l =
  if null l then
  else
    let
      tailMax = myMax (tail l)
      h = head
    in
      if isJust tailMax then
        if h > fromJust tailMax then Just h
        else tailMax
      else Just h
```
```hs
myMax2 [] = Nothing
myMax2 (h : t) =
  let
    maxIter (max, []) = max
    maxIter (max, h : t) =
      if h > max then maxIter (h, t)
      else maxIter (max, t)
  in
    Just (maxIter (h, t))
```

В Haskell используется двумерный синтаксис.

В hugs:
- Промпт REPL отображает полкдюченную библиотеку
- `:type` --- узнать тип выражения
  ```
  > :type (7 * 8)
  7 * 8 :: Num a => a
  > :t myMax
  myMax :: Ord a => [a] -> Maybe a
  > :t "aboba"
  "aboba" :: String
  > :t 3.2
  3.2 :: Fractional a => a
  ```

=== Типы

В haskell есть автоматическое преобразование типов. Это преобразование регулируется программистом.

Num, Fractional --- классы. Каждый класс реализует операции. `Num a` означает то, что `a` --- тип данных такой, что для него выполняются все операции типа `Num`. Т. о. класс --- набор операций.

`Num` содержит операции: `+`, `-`, `*`, `abs`, `sign`.

`->` обозначает отображение (`f :: a -> b`), `=>` обозначает ограничение (`f :: Num a -> b`).

Класс `Eq` содержит операции сравнения на равенство `==`, на неравенство `/=`.

Тип `[a]` обозначает список элементов типа `a`. Тип `(a, b)` обозначает кортеж.

=== Декларативный стиль

Поядок объявления функций не важен. Из-за ленивых вычислений не происходит обращение пока не требуется результат. Но нельзя переопределять существующие имена на одном уровне вложенности.

```hs
myOdd n =
  if n == 0 then false
  else myEven(n - 1)

  in
myEven n =
  if n == 0 then true
  else myOdd(n - 1)
```

Определение блоков в функциональном стиле оформления

```hs
myMax2 [] = Nothing
myMax2 (h : t) = Just (maxIter (h, t))
  where
    maxIter (max, []) = max
    maxIter (max, h : t) =
      if h > max then maxIter (h, t)
      else maxIter (max, t)
```

=== Динамическое окружение

#raw(read("../examples/ex8-dyn-env.hs"), block: true, lang: "sml")

=== Формы значений выражений в Haskell

1. Thunk --- невычисленное выражение.
2. Нормальная форма.
3. Слабая головная нормальная форма. Выражение вычислено в точности до вызова конструктора, параметрами которого являются значение в любой форме.
  ```hs
  kkk = [2 * a + x, 3 - 5 * z, y * 4]
  -- #6 (2 * a + x) : ((3 - 5 * z) : ((y * 4) : [])) thunk

  -- head (x : _) = x
  -- tail (_ : x) = x

  main = do
    print (head (tail kkk))
  -- tail #6
  -- #6 ((2 * a + x)) : (((3 - 5 * z) : ((y * 4) : []))) thunk : thunk
  -- #6-2 (3 - 5 * z) : ((y * 4) : [])
  -- head (tail kkk)
  -- #6 ((2 * a + x)) : (((3 - 5 * z) : ((y * 4) : []))) thunk : СГНФ
  -- #6 ((2 * a + x)) : (((3 - 5 * z) : ((y * 4) : []))) thunk : (-72 : СГНФ)
  -- #6-2-1 3 - 5 * z
  ```
4. Дно (#sym.perp). Если при работе со сложной структурой при вычислении одного из thunk произошла ошибка, он сохраняется как дно, остальные thunk остаются.

```hs
take _ [] = []
take n (x : xs) = x : take (n - 1) xs

drop 0 l = l
drop n (_ : xs) = drop (n - 1) xs

map f [] = []
map f (x : xs) f x : map f xs

zipWith _ [] _ = []
zipWith _ _ [] = []
zipWith f (x : xs) (y : ys) = f x y : zipWith f xs ys
```

=== Бесконечные структуры

```hs
ones = 1 : ones
-- #7 1 : ones
main = do
  take 5 ones
  -- take 5 (1 : ones)
  -- 1 : take 4 #7-2
  -- 1 : take 4 (1 : ones)
  -- 1 : 1 : take 3 #7-2-2
```
```
> take 5 ones
[1, 1, 1, 1]
```

```hs
nat = 1 : zipWith (+) ones nat
main = do
  take 3 nat
  -- take 3 (1 : zipWith (+) ones nat)
  -- take 3 ( 1 : zipWith (+) (1 : 1 : 1 : ...)
  --                         (1 : zipWith (+) ones nat) )
  -- take 3 ( 1 : 2 : zipWith (+) (1 : 1 : ...)
  --                              (zipWith (+) (1 : 1 : ...) nat) )
```
