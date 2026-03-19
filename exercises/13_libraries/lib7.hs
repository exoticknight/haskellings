module Main (main) where

import Data.Maybe (maybe)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (maybe 0 (+1) (Just 5))
  print (maybe 0 (+1) Nothing)
