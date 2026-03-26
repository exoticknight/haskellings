{-# LANGUAGE BangPatterns #-}
module Main (main) where

sumStrict :: [Int] -> Int
sumStrict = go 0
  where
    go !acc [] = acc
    go !acc (x:xs) = go (acc + x) xs

main :: IO ()
main = do
  -- I AM NOT DONE
  print (sumStrict [1..1000000])
