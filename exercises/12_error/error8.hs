module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let x = 5
  if x > 10
    then print x
    else error "x must be greater than 10"
