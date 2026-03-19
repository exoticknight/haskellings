module Main (main) where

data Shape = Circle | Rectangle deriving (Show)

area :: Shape -> Double
area -- I AM NOT DONE

main :: IO ()
main = do
  print (area Circle)
  print (area Rectangle)
