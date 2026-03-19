module Main (main) where

data Point = Point Int Int deriving (Eq, Show)

instance Num Point where
  -- I AM NOT DONE

main :: IO ()
main = print (Point 1 2 + Point 3 4)
