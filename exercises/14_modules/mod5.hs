module MyExport (double, triple) where

double :: Int -> Int
double x = x * 2

triple :: Int -> Int
triple x = x * 3

quadruple :: Int -> Int
quadruple x = x * 4

module Main (main) where

import MyExport

main :: IO ()
main = do
  -- I AM NOT DONE
  print (double 5)
  print (triple 5)
