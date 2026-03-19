module Main (main) where

eval :: String -> Maybe Int
eval s = case reads s of
  [(n, "")] -> Just n
  _ -> Nothing

main :: IO ()
main = do
  -- I AM NOT DONE
  let result = eval "42"
  print result
