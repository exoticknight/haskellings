module Main (main) where

data Pair a = Pair a a deriving (Show)

instance Functor Pair where
  fmap f (Pair a b) = Pair (f a) (f b)

instance Applicative Pair where
  pure a = Pair a a
  Pair f g <*> Pair a b = Pair (f a) (g b)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (fmap (+1) (Pair 1 2))
  print (Pair (+1) (*2) <*> Pair 5 5)
