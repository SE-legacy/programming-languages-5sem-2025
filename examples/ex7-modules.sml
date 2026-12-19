signature MMM = sig
  type pair
  val first : pair -> int            (* селекторы *)
  val second : pair -> int
  val makePair : (int * int) -> pair (* конструктор *)
end

structure M :> MMM = struct
  type pair = int * int
  fun first (u, _) = u
  fun second (_, v) = v
  fun makePair (p as (_, _)) = p
end

structure M1 : MMM = struct
  datatype pair = P of int * int
  fun first (P (u, _)) = u
  fun second (P (_, v)) = v
  fun makePair (u, v) = P (u, v)
end

structure M2 : MMM = struct
  type pair = int -> int
  fun first p = p 1
  fun second p = p 2
  fun makePair (u, v) = 
    fn x => if x = 1 then u else v
end

fun addPair (a : M2.pair, b : M2.pair) : M2.pair =
  M2.makePair (M2.first a + M2.first b, M2.second a + M2.second b)

val test1 = addPair (M2.makePair (1, 2), M2.makePair (3, 4)) 1
val test2 = addPair (M2.makePair (1, 2), M2.makePair (3, 4)) 2
