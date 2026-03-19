module Main (main) where

safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:_) = Just x

safeTail :: [a] -> Maybe [a]
safeTail [] = Nothing
safeTail (_:xs) = Just xs

main :: IO ()
main = do
  -- I AM NOT DONE
  let result = safeHead [1,2,3] >>= safeTail >>= safeHead >>= safeTail >>= safeHead
  print result
