module Main (main) where

newtype Nat = Nat Int
  deriving (Show)

toNat :: Int -> Nat
toNat n
  | n >= 0 = Nat n
  | otherwise = error "Negative number"

addNat :: Nat -> Nat -> Nat
addNat (Nat a) (Nat b) = Nat (a + b)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (toNat 5)
  print (addNat (toNat 3) (toNat 4))
