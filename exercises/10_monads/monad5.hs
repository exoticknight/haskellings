module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let result = [1,2,3] >>= \x -> [x, x*2]
  print result
  let pairs = [1,2] >>= \x -> ['a','b'] >>= \y -> return (x,y)
  print pairs
