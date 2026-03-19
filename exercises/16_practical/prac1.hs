module Main (main) where

evalExpr :: String -> Maybe Int
evalExpr s = case reads s of
  [(n, "")] -> Just n
  _ -> Nothing

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Enter a number to double it:"
  input <- getLine
  case evalExpr input of
    Just n -> print (n * 2)
    Nothing -> putStrLn "Invalid number"
