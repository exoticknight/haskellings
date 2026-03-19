module Main (main) where

class Functor f => Applicative f where
  pure :: a -> f a
  (<*>) :: f (a -> b) -> f a -> f b

main :: IO ()
main = putStrLn "Applicative extends Functor with pure and (<*>)"
