module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let fs = [(+1), (*2), (^2)]
  let xs = [1, 2, 3]
  print (fs <*> xs)
