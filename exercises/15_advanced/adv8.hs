module Main (main) where

data Custom a = C a deriving (Show)

instance Eq a => Eq (Custom a) where
  (C a) == (C b) = a == b

main :: IO ()
main = do
  -- I AM NOT DONE
  print (C 1 == C 1)
  print (C 1 == C 2)
