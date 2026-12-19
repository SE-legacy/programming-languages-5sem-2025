fun fact 0 = 1 (* int -> int *)
  | fact n = n * fact (n - 1)

fun sum [] = 0 (* 'a list -> int *)
  | sum (x :: xs) = x + sum xs

fun pairs [] = []                                 (* 'a list -> 'b list *)
  | pairs [_] = []                                (* 'a list -> 'b list *)
  | pairs (x1 :: x2 :: xs) = (x1, x2) :: pairs xs (* 'a list -> ('a * 'a) list *)


fun delDublicates [] = []                   (* 'a list -> 'b list *)
  | delDublicates (l as [_]) = l            (* 'a list -> 'b list *)
  | delDublicates (x1 :: (xs as x2 :: _)) = (* ''a list -> ''a list *)
      if x1 = x2 then delDublicates xs
      else x1 :: delDublicates xs


fun sum2 [] = NONE
  | sum2 [x] = SOME x
  | sum2 (x :: xs) =
    case sum2 xs
       of SOME y => SOME (x + y)
        | _ => raise Match

fun sum1 [] = NONE               (* 'a list -> 'b option *)
  | sum1 (x :: xs) =
    case sum1 xs
       of SOME y => SOME (x + y) (* int list -> int option (+ по умолчанию подазумевает int) *)
        | NONE => SOME (x + 0.0) (* real list -> real option int) *)

fun sumTrue [] = 0
  | sumTrue ((x, true) :: xs) = x + sumTrue xs
  | sumTrue (_ :: xs) = sumTrue xs
