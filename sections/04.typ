Если есть переменная, значение которой список — значит по факту, эта переменная это ссылка на головной элемент списка. Прямого доступа к остальным элементам списка нет.

Функция `tl` возвращает ссылку на хвост списка, то есть это ссылка на второй элемент по сути.

То есть чтобы получить, например, третий элемент, надо сделать `hd (tl (tl l))`

```sml
fun third (l : int list): int = 
  hd (tl (tl l))
```

Операция доступа к элементу списка — дорогая операция.

```sml
fun del (l : int list, n : int) : int list
  if null l then l
  else if n = 1 then tl l
  else hd l :: del (tl l, n - 1)

```

Поиск элемента в списке

```sml
fun find (l : int list, f : int -> bool) : int option =
  if null l then NONE
  else 
    let val h = hd l
    in
      if f h then SOME h
      else find (tl l, f)
    end
   
```

`null l` возвращает `true`, если `l` это `null` и `false` иначе

== Функции высшего порядка

Функцией высшего порядка называется функция, которая принимает другую функцию в качестве аргумента или возвращает другую функцию как результат

```sml
fun even (n : int) : bool = n mod 2 = 0

find([1, 2, 3], even) (* SOME 2 *)
```

Функция `find` — функция с хвостовой рекурсией.

Можно использовать лямбда-выражения (неименованные функции) и написать вот так:

```sml
fn n => n mod 2 = 0
```

Это выражение, которое выдаёт функцию.

```sml
val even = fn (n : int) => n mod 2 = 0
```

```sml
find([1, 2, 3], fn n => n mod 2 = 0)
```

Для некоторых функций нет смысла иметь имя, имя нам нужно только чтобы на них ссылаться.

```sml
fun myMap (f : int -> int, l : int list) : int list =
  if null l then l
  else f (hd l) :: myMap (f, tl l)

myMap (fn n => n + 1, [1, 2, 3]) (* [2, 3, 4] *)
(******
2 :: myMap (fn n => n + 1, [2, 3])
     3 :: myMap (fn n => n + 1, [3])
          4 :: myMap (fn n => n + 1, [])
          4 :: []
     3 :: 4 :: []
2 :: 3 :: 4 :: []
********)

```

Лямба функция находится в инфиксной форме

```sml
(fn n => n mod 2) 67 (* 1 *)
```

```sml
fun myFilter (f : int -> bool, l : int list) : int list =
  if null l then l
  else
    let val h = hd l
    in if f h then h :: myFilter (f, tl l)
      else myFilter (f, tl l)
    end

myFilter (fn n => n mod 2 = 0, [1,2,3,4]) 

```

```sml
fun find1 (l : int list, f : int -> bool): int option =
  if null l then NONE
  else
    let
      val res = find1 (tl l, f)
    in 
      if isSome res then res
      else let val h = hd l
           in if f h then SOME h
              else NONE
           end
     end

find1 ([1, 2, 3 ,4], fn n => n mod 2 = 0)
(***************
find1 ([1, 2, 3 ,4], fn n => n mod 2 = 0);
  res = find1 ([2, 3, 4], fn n => mod2 = 0);
        res = find1 ([3, 4], fn n => mod2 = 0);
              res = find1 ([4], fn n => mod2 = 0);
                    res = find1 ([], fn n => mod2 = 0);
                          NONE
                    SOME 4
              res = SOME 4
              SOME 4
        res = SOME 4
        SOME 4
  res = SOME 4
  SOME 4
    
***************)
```

```sml
fun badReverse (l : int list) : int list 
  if null l then l
  else badReverse (tl l) @ [hd l]

fun goodReverse (l : int list): int list
  let
    fun revIter (l1 : int list, l2 : int list) : int list =
    if null l1 then l2
    else revIter (tl l1, hd l1 :: l2)
  in
    revIter (l, [])
  end  
```

```sml
fun append (l1 : int list, l2: int list) : int list =
  if null l1 then l2
  else hd l1 :: append (tl l1, l2)
  
```

Функция `append`:

`[1, 2, 3, 4] @ [5, 6, 7, 8`\]
