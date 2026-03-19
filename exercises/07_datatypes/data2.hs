module Main (main) where

data Shape = Circle | Rectangle | Triangle deriving (Show)

describe :: Shape -> String
describe s = case s of
  Circle -> "A circle"
  Rectangle -> "A rectangle"
  Triangle -> "A triangle"

main :: IO ()
main = do
  -- I AM NOT DONE
  print (describe Circle)
