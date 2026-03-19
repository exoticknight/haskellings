module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Enter your name:"
  name <- getLine
  putStrLn ("Hello, " ++ name)
