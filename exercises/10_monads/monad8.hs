module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let f = \x -> Just (x + 1)
  let g = \x -> Just (x * 2)
  let h = \x -> Just (x - 1)
  let m = Just 5
  print (m >>= f >>= g >>= h)
  print (m >>= (\x -> f x >>= g >>= h))
