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
  let result = do
        h <- safeHead [1,2,3]
        t <- safeTail [1,2,3]
        return (h + length t)
  print result
