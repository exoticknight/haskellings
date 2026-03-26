module Main (main) where

-- Foldable abstracts the idea of "folding" or reducing a structure.
-- It works on lists, Maybe, Trees, etc.

main :: IO ()
main = do
  -- I AM NOT DONE
  -- Use `foldMap` to convert a Maybe Int to a String (hint: use show)
  -- foldMap requires a Monoid. String is a Monoid.
  let maybeVal = Just (42 :: Int)
  putStrLn (foldMap show maybeVal)

  -- Use `foldr` from Foldable on a Maybe
  print (foldr (+) 0 maybeVal)