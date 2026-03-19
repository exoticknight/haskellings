module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Enter a number:"
  num <- getLine
  let parsed = reads num :: [(Int, String)]
  if null parsed
    then putStrLn "Invalid number"
    else print (fst (head parsed) * 2)
