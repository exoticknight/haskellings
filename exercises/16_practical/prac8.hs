module Main (main) where

import Control.Concurrent (threadDelay)
import Control.Monad (when)

countdown :: Int -> IO ()
countdown 0 = putStrLn "Done!"
countdown n = do
  putStrLn (show n)
  threadDelay 1000000
  countdown (n - 1)

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Countdown starting..."
  countdown 5
