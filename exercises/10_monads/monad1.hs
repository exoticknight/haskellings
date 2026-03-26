{-# OPTIONS_GHC -Wno-unused-top-binds #-}
module Main (main) where

import Prelude hiding (Monad(..))

class Applicative m => Monad m where
  (>>=) :: m a -> (a -> m b) -> m b
  return :: a -> m a

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Monad typeclass defines (>>=) and return, and requires Applicative"
