module Main (main) where

class Monoid' a where
  mempty' :: a
  mappend' :: a -> a -> a

instance Monoid' [a] where
  -- I AM NOT DONE

main :: IO ()
main = print (mappend' "Hello" "World")
