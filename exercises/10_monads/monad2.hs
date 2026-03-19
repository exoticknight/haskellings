module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let result = Just 5 >>= \x -> Just (x + 1)
  print result
  let nothing = Nothing >>= \x -> Just (x + 1)
  print nothing
