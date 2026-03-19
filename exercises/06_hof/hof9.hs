module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (curry fst 1 2)
  print (uncurry (+) (3, 4))
