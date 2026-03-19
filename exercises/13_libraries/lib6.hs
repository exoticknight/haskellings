module Main (main) where

import Data.Char (toUpper, toLower, chr, ord)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (map toUpper "hello")
  print (map toLower "WORLD")
  print (ord 'A')
  print (chr 65)
