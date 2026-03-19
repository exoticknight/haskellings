module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  print (Just (+1) <*> Just 5)
  print (fmap (+1) (Just 5))
  print (return (+1) >>= \f -> return (f 5))
