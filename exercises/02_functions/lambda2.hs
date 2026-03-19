module Main (main) where

main :: IO ()
main = print ((\x y -> x + y) 3 7)
