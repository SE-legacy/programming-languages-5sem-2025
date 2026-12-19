fun even (x : int) : bool = x mod 2 = 0

fun find (l : int list, f : int -> bool) : int option =
  if null l then NONE
  else
    let val h = hd l
    in 
      if f h then SOME h
      else find (tl l, f)
    end

val test1 = find ([~1, ~5, 0, 4, 1], even)
val test2 = find([1, 3, 5, 8], fn n => n mod 2 = 0)

fun myMap (f : int -> int, l : int list) : int list =
  if null l then l
  else f (hd l) :: myMap (f, tl l)

val test3 = myMap(fn n => n + 1, [1, 2, 3, 4])

fun myFilter (f : int -> bool, l : int list) : int list =
  if null l then l
  else
    let val h = hd l
    in
      if f h then h :: myFilter(f, tl l)
      else myFilter(f, tl l)
    end

val test3 = myFilter(fn n => n mod 2 = 0, [1, 2, 3, 4])

fun findLast (l : int list, f : int -> bool) : int option =
  if null l then NONE
  else
    let
      val res = findLast(tl l, f)
    in
      if isSome res then res
      else let val h = hd l
           in if f h then SOME h
              else NONE
           end
    end

val test4 = findLast ([0, 2, 3, 7, 4, 5], fn n => n mod 2 = 0)

fun append (l1 : int list, l2 : int list) : int list =
  if null l1 then l2
  else hd l1 :: append (tl l1, l2)

val test5 = append ([1, 2], [3, 4])

fun badReverse (l : int list) : int list =
  if null l then l
  else badReverse (tl l) @ [hd l]

fun goodRevers (l : int list) : int list =
  let
    fun revIter (l1 : int list, l2 : int list) : int list =
      if null l1 then l2
      else revIter (tl l1, hd l1 :: l2)
  in 
    revIter (l, [])
  end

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

fun myFoldl (f, acc, l) =
  if null l then acc
  else myFoldl (f, f (hd l, acc), tl l)

fun myFoldr (f, acc, l) =
  if null l then acc
  else f (hd l, myFoldr (f, acc, tl l))
