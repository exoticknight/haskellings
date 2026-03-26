module Main (main) where

-- Traversable allows you to traverse a structure while performing an Applicative action.

main :: IO ()
main = do
  -- I AM NOT DONE
  -- Use `traverse` to read multiple lines of input (mocked here as IO actions)
  let actions = [return "Hello", return "Traversable"] :: [IO String]
  
  -- sequenceA evaluates a structure of Applicative actions and collects the results
  results <- sequenceA actions
  print results

  -- Use traverse to apply a function returning IO across a list
  let numbers = [1, 2, 3] :: [Int]
  results2 <- traverse (\n -> print n >> return (n * 2)) numbers
  print results2