module Main (main) where

import Data.List (foldl')

main :: IO ()
main = do
  -- I AM NOT DONE
  -- Note: In real-world Haskell, 'foldl' is an anti-pattern due to space leaks.
  -- You should almost always use the strict version 'foldl'' from Data.List instead.
  print (foldl' (+) 0 [1..10])
  print (foldl' (-) 0 [1..5])
