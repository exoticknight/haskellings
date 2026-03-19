module Main (main) where

maybeToInt :: Maybe Int -> Int
maybeToInt m = case m of -- I AM NOT DONE

main :: IO ()
main = print (maybeToInt (Just 42))
