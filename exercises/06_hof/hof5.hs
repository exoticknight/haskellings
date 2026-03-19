module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (foldl1 (+) [1..10])
  print (foldr1 max [1..10])
