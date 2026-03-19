module Main (main) where

always :: a -> String
always _ = "I match anything"

main :: IO ()
main = do
  -- I AM NOT DONE
  print (always 42)
  print (always "hello")
