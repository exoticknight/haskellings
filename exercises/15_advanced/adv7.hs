{-# LANGUAGE MultiParamTypeClasses #-}
module Main (main) where

class Foo a b where
  foo :: a -> b -> String

instance Foo Int Bool where
  foo 0 _ = "zero int"
  foo _ False = "not false int"
  foo _ _ = "other"

main :: IO ()
main = do
  -- I AM NOT DONE
  print (foo (0 :: Int) True)
  print (foo (1 :: Int) False)
