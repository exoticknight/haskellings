module Main (main) where

import Data.List (group, inits, tails)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (group [1,1,2,2,2,3,1])
  print (inits [1,2,3])
  print (tails [1,2,3])
