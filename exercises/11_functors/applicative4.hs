module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (liftA2 (+) (Just 1) (Just 2))
  print (liftA2 (+) (Just 1) Nothing)
  print (liftA2 (:) (Just 1) (Just [2,3]))
