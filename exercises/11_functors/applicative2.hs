module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (Just (+1) <*> Just 5)
  print (Just (+1) <*> Nothing)
  print (Nothing <*> Just 5)
