module Main (main) where

import Data.List (words, length)

wc :: String -> (Int, Int, Int)
wc s = (lines', words', chars')
  where
    lines' = length (lines s)
    words' = length (words s)
    chars' = length s

main :: IO ()
main = do
  -- I AM NOT DONE
  let text = "Hello world\nHaskell is great\nGoodbye"
  print (wc text)
