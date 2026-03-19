module Main (main) where

data Priority = Low | Medium | High

instance Ord Priority where
  -- I AM NOT DONE

main :: IO ()
main = do
  print (Low < Medium)
  print (High > Low)
