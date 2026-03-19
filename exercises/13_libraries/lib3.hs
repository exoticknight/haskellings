module Main (main) where

import Data.List (permutations, sort, sortBy)
import Data.Ord (compare)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (permutations "abc")
  print (sort [3,1,4,1,5,9])
  print (sortBy compare [(3,"c"), (1,"a"), (2,"b")])
