module Main (main) where

describe :: Maybe a -> String
describe m = case m of -- I AM NOT DONE

main :: IO ()
main = do
  print (describe (Just 5))
  print (describe Nothing)
