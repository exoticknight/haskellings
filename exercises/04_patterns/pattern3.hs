module Main (main) where

myFst :: (a, b) -> a
myFst -- I AM NOT DONE

mySnd :: (a, b) -> b
mySnd -- I AM NOT DONE

main :: IO ()
main = do
  print (myFst (1, 2))
  print (mySnd (1, 2))
