module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print [x | x <- [1..100], x `mod` 3 == 0, x `mod` 5 == 0]
