module Main (main) where

type Name = String
type Age = Int
type Person = (Name, Age)

type AssocList k v = [(k, v)]

main :: IO ()
main = do
  -- I AM NOT DONE
  let p :: Person
      p = ("Alice", 30)
  print p
  let lookup :: Eq k => k -> AssocList k v -> Maybe v
      lookup _ _ = Nothing
  print (lookup "a" [("a", 1), ("b", 2)] :: Maybe Int)
