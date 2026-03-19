module Main (main) where

data Person = Person { personName :: String, personAge :: Int }
  deriving (Show, Eq)

main :: IO ()
main = do
  -- I AM NOT DONE
  let person = Person "Alice" 30
  print person
  print (personName person)
  print (personAge person)
