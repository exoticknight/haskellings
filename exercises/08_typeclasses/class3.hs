module Main (main) where

data TrafficLight = Red | Yellow | Green

instance Eq TrafficLight where
  Red == Red = True
  Yellow == Yellow = True
  Green == Green = True
  _ == _ = False

main :: IO ()
main = do
  -- I AM NOT DONE
  print (Red == Red)
  print (Red /= Yellow)
