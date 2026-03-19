module Main (main) where

data Person = Person { name :: String, age :: Int } deriving (Show)

main :: IO ()
main = do
  -- I AM NOT DONE
  let p = Person "Bob" 25
  print (name p)
  print (age p)
