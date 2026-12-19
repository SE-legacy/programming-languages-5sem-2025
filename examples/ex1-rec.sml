fun fact(n: int): int =
  if n > 0 then n * fact(n - 1) else 1

fun fact1(n: int): int =
  let
    fun factIter(i: int, acc: int): int =
      if i > n then acc else factIter(i + 1, acc * i)
  in
    factIter(2, 1)
  end

fun odd(n: int): bool =
  if n = 0 then false
  else even(n - 1)
and even(n: int): bool =
  if n = 0 then true
  else odd(n - 1)
