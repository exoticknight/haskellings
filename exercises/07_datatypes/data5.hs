module Main (main) where

data Person = Person { name :: String, age :: Int } deriving (Show)

main :: IO ()
main = do
  -- I AM NOT DONE
  let p = Person "Alice" 30
  print p
