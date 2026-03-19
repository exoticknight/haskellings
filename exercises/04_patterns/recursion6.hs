module Main (main) where

even' :: Int -> Bool
even' 0 = True
even' n = odd' (n - 1)

odd' :: Int -> Bool
odd' 0 = False
odd' n = even' (n - 1)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (even' 4)
  print (odd' 3)
