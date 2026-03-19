module Main (main) where

data Color = Red | Green | Blue

instance Show Color where
  -- I AM NOT DONE

main :: IO ()
main = do
  print Red
  print Green
