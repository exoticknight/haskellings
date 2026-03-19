module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let m = Just 5
  print (m >>= return)
