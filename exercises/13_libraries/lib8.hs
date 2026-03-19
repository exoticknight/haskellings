module Main (main) where

import Data.Maybe (mapMaybe, catMaybes)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (mapMaybe safeHead [[1,2], [], [3,4], []])
  print (catMaybes [Just 1, Nothing, Just 2])
