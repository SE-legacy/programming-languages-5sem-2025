== Классы в Haskell

Класс — это лишь семейство операций

Стоит найти в системе файл Hugs.hs

Класс `Eq` достаточно простой класс: в нём есть функция сравнения на равенство и на неравенство, возвращает True или False

Классы тоже можно реализовывать с ограничения типов: так класс `Ord` может быть реализован только для тех типов, которые реализуют `Eq`

При привязке типа к классу можно сделать минимальную реализацию

Новый тип можно сделать с помощью конструкции `data`:

```haskell
data MyBool = MyTrue
            | MyFalse

data MyList a = Null
              | Cons a (MyList a)

```

`a` — это переменная типа, она будет заменять какой-либо тип данных

```haskell
Cons 4 (Cons 5 Null)
```

Эта функция на экран ничего не выдаст, потому что у MyList нет функции Show

Чтобы превращать тип в строку, достаточно реализовать для него Show

Это можно сделать несколькими способами:

Можно  сделать `MyList a` наследником `Show`

```haskell
instance Show (MyList a where)
  show Null == "Null"
  show (Cons x y) = "Cons (" ++ show x ++ ") (" ++ show y ++ ")"
```

Так как в минимальной реализации требуют `show`, сделаем её

Но получается так, что `x` тоже должен иметь функцию `show`.

Мы можем указать это:

```haskell
instance (Show a) => Show (MyList a) where
  show Null == "Null"
  show (Cons x y) = "Cons (" ++ show x ++ ") (" ++ show y ++ ")"
```

Привяжем `myBool` к `Show`:

```haskell
instance Show (MyBool) where
  show MyTrue = "MyTrue"
  show MyFalse = "MyFalse"
```

В каком виде конструктор вызывается, в таком будет выдаваться и результат:

```haskell
data MyBool = MyTrue
            | MyFalse
     deriving Show
```

`deriving` позволяет избавиться от рутины при определении типов

Определим `MyBool` наследником класса `Eq`:

```haskell
instance Eq (MyBool) where
  (==) MyTrue MyTrue = True
  (==) MyFalse MyFalse = True
  (==) _ _ = False
```

Это тоже можно добавить через `deriving`.

```haskell
instance Num (MyBool) where
  a + b = if a == b then MyFalse else MyTrue

  (*) MyTrue MyTrue = MyTrue
  (*) _ _ = MyFalse

  negate MyTrue = MyFalse
  negate _ = MyTrue

  abs a = a
  signum a = a

  fromInt n =
    if n == 0 then MyFalse else MyTrue
```

```haskell
data Pair a = Pair (a, a)
  deriving (Eq, Show)
```

```haskell
instance Num (Pair a) where
  (+) (Pair (a, b)) (Pair (c, d)) = Pair (a + c, b + d)
  (-) (Pair (a, b)) (Pair (c, d)) = Pair (a - c, b - d)
  (*) (Pair (a, b)) (Pair (c, d)) = Pair (a * c, b * d)
  abs (Pair (a, b)) = Pair (abs a, abs b)
  signum (Pair (a, b)) = Pair (signum a, signum b)
  fromInteger n = Pair (fromInteger n, 0)
```

Здесь у нас не хватате ограничения на типы:

```haskell
instance (Num a) => Num (Pair a) where
  (+) (Pair (a, b)) (Pair (c, d)) = Pair (a + c, b + d)
  (-) (Pair (a, b)) (Pair (c, d)) = Pair (a - c, b - d)
  (*) (Pair (a, b)) (Pair (c, d)) = Pair (a * c, b * d)
  abs (Pair (a, b)) = Pair (abs a, abs b)
  signum (Pair (a, b)) = Pair (signum a, signum b)
  fromInteger :: Integer -> Pair a
  fromInteger n = Pair (fromInteger n, 0)
```

```haskell
Pair (Pair (3, 5), Pair (4, 6))
-- тип - Pair (Pair a)
```

Тогда здесь вызовы `fromInteger` будут такими:

```haskell
fromInteger :: Integer -> Pair a
fromInteger :: Integer -> Pair (Pair Integer)
fromInteger
```

Тогда здесь у нас не полиморфная функция, а перегруженная.

Функция сложения полиморфная, потому что ей на вход приходят значения полиморфного типа. С другой стороны, функция `fromInteger` — перегружена. Да и функция сложения перегружена. Потому что полиморфные функции перегружаются по рецептам

Полиморфная функция принимает полиморфный аргумент

Перегруженная функция имеет для каждого типа аргумента свой собственный рецепт

В C++ перегрузка определялась набором элементов. В Haskell функции перегружаются не только по аргументам. В нашем  примере все функции `fromInteger` имеют один и тот же тип аргумента — число, но отличаются результатами.

Привязка к классам позволяет для нового типа результата перегружать функции.
