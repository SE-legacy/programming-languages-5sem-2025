fun del (l : int list, n : int) : int list =
  if null l then l
  else if n = 1 then tl l
       else hd l :: del (tl l, n - 1)

(*
del ([1, 2, 3], 3)
  1 :: del ([2, 3], 2)
    2 :: del ([3], 3)
    2 :: nil
  1 :: 2 :: nil
*)

