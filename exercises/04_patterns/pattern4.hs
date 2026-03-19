module Main (main) where

firstAndRest :: [a] -> (a, [a])
firstAndRest x@(h:t) = (h, t)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (firstAndRest [1, 2, 3])
