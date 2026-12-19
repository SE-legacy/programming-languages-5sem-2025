== Контейнеры

Контейнер --- тип данных, содержащий элементы каких-либо типов, например `int list`, `int * real`.

Для написания своего контейнера нужно написать свой тип данных.

Контейнер всегда имеет конструктор, например `::` для `list`.

=== `datatype`

Используется для описания собственных типов данных используется конструкция. В частном случае:

```
datatype <имя типа> =
  constructor1 | constructor2 | constructor3 ...
```

Где конструктор:

```
<имя конструктора> of параметры
```

```sml
datatype myIntList = NULL
                   | CONS of int * myIntList
```

```
- NULL;
val it = NULL : myIntList
- CONS (3, NULL);
val it = CONS (3,NULL) : myIntList
- CONS (5, CONS(3, NULL));
val it = CONS (5,CONS (3,NULL)) : myIntList
```

Переменные типа --- значение которых --- тип данных.

```sml
datatype 'a myIntList = NULL
                   | CONS of 'a * 'a myIntList
```

```
- NULL;
val it = NULL : 'a myIntList
- CONS(3, NULL);
val it = CONS (3,NULL) : int myIntList
- CONS (5, CONS(3, NULL));
val it = CONS (5,CONS (3,NULL)) : int myIntList
- CONS ("a", CONS("b", NULL));
val it = CONS ("a",CONS ("b",NULL)) : string myIntList
```

```sml
datatype 'a myOption = MY_NONE | MY_NONE of 'a
```

=== `type`

Добавляет синоним для типа.

```sml
type person = int * real * string
```

```
- val p : person = (2, 3.0, "Ivan");
val p = (2,3,"Ivan") : person
```

== Сопоставление с образцом (шаблоном) (pattern matching)

=== `val`

```
val образец = выражение
```

В шаблоне могут встречаться

- идентификаторы
  ```sml
  val (a, b) = (4, 5)
  ```
- вызовы конструкторов
  ```sml
  val x1 :: x2 :: xs = [1, 2, 3, 4, 5]
  ```

  ```
  val x1 = 1 : int
  val x2 = 2 : int
  val xs = [3,4,5] : int list
  ```
- джокер (wild card) --- знак подчеркивания (`_`)
  ```sml
  val x1 :: _ :: xs = [1, 2, 3, 4, 5]
  ```

  ```
  val x1 = 1 : int
  val xs = [3,4,5] : int list
  ```
- литералы типов, допускающих сравнение на равенство
  ```sml
  val 1 :: x2 :: xs = [1, 2, 3, 4, 5]
  ```

  ```
  val x2 = 2 : int
  val xs = [3,4,5] : int list
  ```

  Если 1 не совпадает --- ошибка.
- дополнительные обозначения, введенные с помощью `as`
  ```sml
  val x1 :: (x1s as x2 :: xs) = [1, 2, 3, 4, 5]
  ```

  ```
  val x1 = 1 : int
  val x1s = [2,3,4,5] : int list
  val x2 = 2 : int
  val xs = [3,4,5] : int list
  ```

=== `case`

```sml
fun myMax1 (l : int list) : int option =
  case l
    of [] => NONE
     | h :: [] => SOME h
     | h :: t =>
        let
          val res as (SOME m) = myMax1 t
        in
          if m > h then res
          else SOME h
        end
```

Вычисляется первая ветка, подходящая под шаблон.

Если функция представляет собой выражение `case`, то можно использовать синтаксический сахар:

```sml
fun myMax2 [] = NONE
  | myMax2 (h :: []) = SOME h
  | myMax2 (h :: t)  =
      let
        val res as (SOME m) = myMax2 t
      in
        if m > h then res
        else SOME h
      end
```

В шаблонах можно указывать типы:
```
  | myMax2 ((h : real) :: []) = SOME h
```

```sml
fun delDublicates [] = []
  | delDublicates (l as [_]) = l
  | delDublicates (x1 :: (xs as x2 :: _)) =
      if x1 = x2 then delDublicates xs
      else x1 :: delDublicates xs

fun delDublicates1 l =
  case l
    of [] => []
     | [_] = l
     | (x1 :: (xs as x2 :: _)) =
         if x1 = x2 then delDublicates1 xs
         else x1 :: delDublicates1 xs
```
