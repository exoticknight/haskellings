module Main (main) where

main :: IO ()
main = print ((\x -> x + 1) 5)
