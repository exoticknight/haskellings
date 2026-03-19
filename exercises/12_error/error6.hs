module Main (main) where

import Data.Either (partitionEithers)

main :: IO ()
main = do
  -- I AM NOT DONE
  let results = [Left "error1", Right 1, Left "error2", Right 2, Left "error3"]
  print (partitionEithers results)
