module Main (main) where

isZero :: Int -> String
isZero 0 = "Zero"
isZero _ = "Not zero"

main :: IO ()
main = do
  -- I AM NOT DONE
  print (isZero 0)
  print (isZero 5)
