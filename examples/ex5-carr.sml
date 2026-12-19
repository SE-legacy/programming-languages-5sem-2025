fun getCounter (n : int) : (int -> int) =
  fn x => x + n
(* Синтаксический сахар: *)
fun getCounter1 n x = x + n


fun g x =
  fn y =>
    fn z =>
      fn p =>
        x * z + p * y

fun g1 x y z p = x * z + p * y

(*
g 1   => 1 * z + p * y
g 1 2 => 1 * z + p * 2
*)
