module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Enter first number:"
  x <- getLine
  putStrLn "Enter second number:"
  y <- getLine
  putStrLn ("You entered: " ++ x ++ " and " ++ y)
