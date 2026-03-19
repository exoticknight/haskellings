module Main (main) where

data Circle = Circle Double deriving (Show)

area :: Circle -> Double
area (Circle r) = pi * r * r

main :: IO ()
main = do
  -- I AM NOT DONE
  print (area (Circle 5.0))
