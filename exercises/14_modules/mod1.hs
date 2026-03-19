module MyModule where

double :: Int -> Int
double x = x * 2

triple :: Int -> Int
triple x = x * 3

module Main (main) where

import MyModule

main :: IO ()
main = do
  -- I AM NOT DONE
  print (double 5)
  print (triple 5)
