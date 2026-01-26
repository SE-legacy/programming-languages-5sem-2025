// NOTE: Лекция 3. 16.09.2025

Значения типа данных unit --- () // NOTE: аля void

```sml
- ();
val it = () : unit
```

```sml
- 2 + 3;
val it = 5 : int
```

```sml
- val a = 5 + 7;
val a = 12 : int
```

```sml
use "...." => ()
```

т.е. в конце всегда 
```sml
val it = () : unit
```

```sml
fun f(l: 'a list) : 'a = hd (tl (tl l))
```

```sml
fun f(l: 'a list, l': 'b list) : 'a * b' =
	(hd (tl (tl l)), hd (tl (tl l')))
```

Функции выше называют полиморфными. Сам факт того что имеется такая функция,
которая может принимать различные варианты типов, называюся полиморфными

```
fun f'' (l: ''a list) : ''a list =
	if null then l = []
	else if null (tl l) then l
	else if hd l = hd (tl l) then f'(tl l)
	else hd :: f''(tl l)
```

''a --- используется для типов которые можно сравнить через '='

Напишем функцию, которая будет переворачивать список:
[1, 2, 3, 4, 5] => [5, 4, 3, 2, 1]

```
fun reverse (l: 'a list) : a' list =
	let 
		fun revHelper (l: 'a list, acc: 'a list): 'a list =
			if null l then acc
			else revHelper(tl l, hd l :: acc)
	in
		revHelper (l, [])
	end
```

В SML есть специальный тип данных 
```sml
<тип> option => NONE или SOME
```

```sml
fun search (l: 'a list, f: 'a -> bool) : a' option =
	if null l then NOne
	else
		let
			val b = hd l
		in
			if f b then Some B
			else search(tl l, f)
		end
```

```sml
isSome a => true, если option содержит a'
valOf : 'a option -> 'a
```

