module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (fmap (+1) (Just 5))
  print (fmap (+1) Nothing)
  print (fmap (+1) [1,2,3])
