module Main (main) where

class Functor f where
  fmap :: (a -> b) -> f a -> f b

main :: IO ()
main = putStrLn "Functor typeclass provides fmap for lifting functions"
