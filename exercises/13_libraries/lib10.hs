module Main (main) where

import Data.Either (lefts, rights, either)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (lefts [Left "a", Right 1, Left "b", Right 2])
  print (rights [Left "a", Right 1, Left "b", Right 2])
  print (either length (+1) (Left "hello"))
  print (either length (+1) (Right 5))
