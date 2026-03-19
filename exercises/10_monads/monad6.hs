module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let f x = Just (x + 1)
  print (return 5 >>= f)
  print (f 5)
