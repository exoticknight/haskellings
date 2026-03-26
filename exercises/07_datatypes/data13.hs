{-# LANGUAGE RecordWildCards #-}
module Main (main) where

data Person = Person { name :: String, age :: Int } deriving (Show)

printPerson :: Person -> IO ()
printPerson Person{..} = do
  -- I AM NOT DONE
  -- Use RecordWildCards to access fields directly
  putStrLn ("Name: " ++ name)
  putStrLn ("Age: " ++ show age)

main :: IO ()
main = printPerson (Person "Alice" 30)