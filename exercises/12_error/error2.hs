module Main (main) where

import Data.Maybe (catMaybes)

main :: IO ()
main = do
  -- I AM NOT DONE
  let maybes = [Just 1, Nothing, Just 2, Nothing, Just 3]
  print (catMaybes maybes)
