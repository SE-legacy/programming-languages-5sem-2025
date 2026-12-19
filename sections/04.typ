== Основные операции над списками

#raw(read("../examples/ex2-list.sml"), block: true, lang: "sml")

=== Лямбда-выражения (неименованные функции)

Выражение, значением которого является функция

```sml
fn (n : int) => n mod 2 = 0
```

#raw(read("../examples/ex3-list.sml"), block: true, lang: "sml")

Append:
```sml
[1, 2] @ [3, 4]
```
