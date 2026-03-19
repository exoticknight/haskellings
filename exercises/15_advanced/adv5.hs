module Main (main) where

{-# LANGUAGE BangPatterns #-}

sumStrict :: [Int] -> Int
sumStrict [] = 0
sumStrict (!x:xs) = x + sumStrict xs

main :: IO ()
main = do
  -- I AM NOT DONE
  print (sumStrict [1..1000000])
