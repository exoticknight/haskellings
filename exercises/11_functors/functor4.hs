module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let f = (+1)
  let g = (*2)
  let left = fmap (f . g) (Just 5)
  let right = (fmap f . fmap g) (Just 5)
  print (left == right)
