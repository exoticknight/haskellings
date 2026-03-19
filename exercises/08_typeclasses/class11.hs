module Main (main) where

class Eq a => Ord a where
  compare :: a -> a -> Ordering
  (<), (<=), (>=), (>) :: a -> a -> Bool
  max, min :: a -> a -> a

main :: IO ()
main = do
  print (compare 3 5)
  print (max 3 5)
  print (min 3 5)
