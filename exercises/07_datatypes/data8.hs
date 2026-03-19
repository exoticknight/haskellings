module Main (main) where

safeHead :: [a] -> Maybe a
safeHead -- I AM NOT DONE

main :: IO ()
main = do
  print (safeHead [1,2,3])
  print (safeHead [])
