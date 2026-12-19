== Дыры-макросы

`,@` --- следующее выражение возвращает список, и элементы этого списка внедряются в активный список.

*Дыры-макросы (протечка макроса)* --- сгенерированный макросом код выполняется не так, как было задумано.

```
#DEFINE SQR(X) = X * X

a = SQR(5 + 4)
// a = 5 + 4 * 5 + 4
```

=== Первый вид протечки

Основной вид протечки --- захват имени, который представляет из себя конфликт идентификаторов.

```lisp
(defmacro while-less (expr1 expr2 expr3)
  `(labels ((name ()
              (if (< ,expr1 ,expr2)
                  (progn ,expr3
                        (name)))))
    (name)))
; (labels ((name ()
;            (if (< expr1 expr2)
;                (progn expr3
;                      (name)))))
;   (name))
```
```
* (setq a 1)
1
* (setq b 15)
15
* (while-less a b (incf a 2))
NIL
* a
15
```
Определим дополнительно функцию
```lisp
(defun name (n) (+ n 5))
```

```
* (setq a 1)
1
* (setq b 15)
15
* (while-less a b (incf a (name 1)))
ОШИБКА
* (macroexpand-1 '(while-less a b (incf a (name 1))))
(LABELS ((NAME ()
           (IF (< A B)
               (PROGN (INCF A (NAME 1)) (NAME)))))
  (NAME))
T
```

```lisp
(defmacro while-less (expr1 expr2 expr3)
  (let ((func-name (gensym)))
    `(labels ((,func-name ()
                (if (< ,expr1 ,expr2)
                    (progn ,expr3
                          (,func-name)))))
      (,func-name))))
```
```
* (while-less a b (incf a (name 1)))

```
