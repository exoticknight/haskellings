module Main (main) where

import Data.List (intersperse, intercalate)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (intersperse ',' "abcd")
  print (intercalate ", " ["hello", "world", "haskell"])
