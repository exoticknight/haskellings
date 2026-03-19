module Main (main) where

main :: IO ()
main = print (let x = 10; y = 20 in x + y)
