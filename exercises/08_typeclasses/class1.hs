module Main (main) where

class Eq' a where
  (==') :: a -> a -> Bool

main :: IO ()
main = putStrLn "Define a type class Eq' with (==') method"
