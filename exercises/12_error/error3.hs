module Main (main) where

import Data.Maybe (fromMaybe)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (fromMaybe 0 (Just 42))
  print (fromMaybe 0 Nothing)
