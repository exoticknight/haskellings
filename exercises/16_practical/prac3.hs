module Main (main) where

type Contact = (String, String)
type Contacts = [Contact]

addContact :: Contacts -> String -> String -> Contacts
addContact contacts name phone = (name, phone) : contacts

findContact :: Contacts -> String -> Maybe String
findContact [] _ = Nothing
findContact ((n, p):cs) name
  | n == name = Just p
  | otherwise = findContact cs name

main :: IO ()
main = do
  -- I AM NOT DONE
  let contacts = [("Alice", "1234"), ("Bob", "5678")]
  print (findContact contacts "Alice")
  print (findContact contacts "Charlie")
