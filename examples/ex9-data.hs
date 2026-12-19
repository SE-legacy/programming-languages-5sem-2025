data MyBool = MyTrue
            | MyFalse
    deriving (Show, Eq)
-- instance Show MyBool where
--   show MyTrue = "MyRrue"
--   show MyFalse = "MyFalse"
-- instance Eq MyBool where
--   (==) MyTrue MyTrue = True
--   (==) MyFalse MyFalse = True
--   (==) _ _ = False
instance Num MyBool where
  a + b = if a == b then MyFalse else MyTrue

  (*) MyTrue MyTrue = MyTrue
  (*) _ _ = MyFalse

  negate MyTrue = MyFalse
  negate MyFalse = MyTrue

  abs a = a

  signum a = a

  fromInteger 0 = MyFalse
  fromInteger _ = MyTrue

data MyList a = Null     -- полиморфный тип
              | Cons a (MyList a)
    deriving Show
-- instance (Show a) => Show (MyList a) where
--   show Null = "Null"
--   show (Cons x y) = "Cons ("
--                     ++ show x
--                     ++ ") ("
--                     ++ show y
--                     ++ ")"

data Pair a = Pair (a, a)
  deriving (Eq, Show)

instance (Num a) => Num (Pair a) where
  (+) (Pair (a, b)) (Pair (c, d)) = Pair (a + c, b + d)
  (-) (Pair (a, b)) (Pair (c, d)) = Pair (a - c, b - d)
  (*) (Pair (a, b)) (Pair (c, d)) = Pair (a * c, b * d)
  abs (Pair (a, b)) = Pair (abs a, abs b)
  signum (Pair (a, b)) = Pair (signum a, signum b)
  fromInteger n = Pair(fromInteger n, 0)
