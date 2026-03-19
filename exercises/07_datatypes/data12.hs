module Main (main) where

data Tree a = Leaf a | Node (Tree a) (Tree a) deriving (Show)

height :: Tree a -> Int
height -- I AM NOT DONE

main :: IO ()
main = do
  let t = Node (Leaf 1) (Node (Leaf 2) (Leaf 3))
  print (height t)
