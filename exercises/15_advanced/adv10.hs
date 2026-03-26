module Main (main) where

import Control.Monad.State

-- StateT allows you to thread state through computations.

type Counter a = State Int a

increment :: Counter ()
increment = do
  -- I AM NOT DONE
  -- Use `get` to read state, `put` to set state, or `modify` to update it
  n <- get
  put (n + 1)

main :: IO ()
main = do
  -- execState evaluates the State monad and returns the final state
  let finalState = execState (increment >> increment) 0
  print finalState