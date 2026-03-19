module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Enter your name:"
  name <- getLine
  putStrLn "Enter your age:"
  age <- getLine
  putStrLn ("Name: " ++ name ++ ", Age: " ++ age)
