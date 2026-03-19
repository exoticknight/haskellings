module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let x = return 42 :: IO Int
  val <- x
  print val
