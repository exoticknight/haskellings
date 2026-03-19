module Main (main) where

data Bool' = True' | False'

instance Eq' Bool' where
  -- I AM NOT DONE

main :: IO ()
main = print (True' ==' False')
