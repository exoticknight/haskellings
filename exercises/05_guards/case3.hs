module Main (main) where

describeList :: [a] -> String
describeList xs = case xs of -- I AM NOT DONE

main :: IO ()
main = do
  print (describeList [])
  print (describeList [1])
  print (describeList [1,2,3])
