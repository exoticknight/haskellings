module Main (main) where

import Data.Either (partitionEithers, lefts, rights)

main :: IO ()
main = do
  -- I AM NOT DONE
  let eithers = [Left "a", Right 1, Left "b", Right 2]
  print (partitionEithers eithers)
