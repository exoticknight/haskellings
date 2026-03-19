module Main (main) where

import Data.Char (isLetter, isDigit, isUpper, isLower)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (filter isLetter "abc123def")
  print (filter isDigit "abc123def")
  print (isUpper 'A')
  print (isLower 'a')
