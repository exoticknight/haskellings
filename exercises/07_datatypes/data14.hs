{-# LANGUAGE OverloadedRecordDot #-}
module Main (main) where

data Person = Person { name :: String, age :: Int } deriving (Show)

main :: IO ()
main = do
  -- I AM NOT DONE
  -- Use OverloadedRecordDot (GHC 9.2+) to access fields using dot notation
  let p = Person "Bob" 25
  putStrLn ("Name: " ++ p.name)
  putStrLn ("Age: " ++ show p.age)