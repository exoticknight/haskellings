module Main (main) where

circleArea :: Double -> Double
circleArea r = pi * r * r
  where pi = 3.14159 -- I AM NOT DONE

main :: IO ()
main = print (circleArea 5.0)
