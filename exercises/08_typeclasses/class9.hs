module Main (main) where

data Color = Red | Green | Blue deriving (Eq, Show, Ord)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (Red == Red)
  print (Red < Green)
