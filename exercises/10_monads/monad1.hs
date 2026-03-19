module Main (main) where

class Monad m where
  (>>=) :: m a -> (a -> m b) -> m b
  return :: a -> m a

main :: IO ()
main = putStrLn "Monad typeclass defines (>>=) and return"
