module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (foldr (:) [] [1,2,3])
  print (foldr (+) 0 [1,2,3])
