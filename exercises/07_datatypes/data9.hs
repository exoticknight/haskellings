module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (Left "error" :: Either String Int)
  print (Right 42 :: Either String Int)
