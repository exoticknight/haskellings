module Main (main) where

safeDiv :: Int -> Int -> Either String Int
safeDiv -- I AM NOT DONE

main :: IO ()
main = do
  print (safeDiv 10 2)
  print (safeDiv 10 0)
