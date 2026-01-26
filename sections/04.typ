/ Контейнер: --- это структура данных, которая содержит в себе значения 
	какого-либо типа.

+ Определение синонимов типов данных
+ Определение контейнеров
```sml
datatype color = Red | Blue | White | Orange | Black
```

color --- имя типа

```sml
val a = Red
```

Определним свой тип списка:
```sml
datatype myList = NIL | CONS of int * myList
```

```sml
val l = NIL
val l1 = CONS(3, CONS(2, CONS(15, NIL)))
```
== Сопоставление с образцом, разложение по шаблону

+ Конструктор
+ Идентификатор
+ Джокер (wildcard, знак подчеркивания)
+ \<шаблон> as

```sml
val SOME(a) = SOME(15)
val (_, month, _)
```

