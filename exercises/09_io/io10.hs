module Main (main) where

import Control.Monad (when)

main :: IO ()
main = do
  -- I AM NOT DONE
  let x = 5
  when (x > 0) $ putStrLn "x is positive"
  when (x < 0) $ putStrLn "x is negative"
