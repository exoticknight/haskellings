module Main (main) where

import Control.Monad.Reader

-- The ReaderT pattern is standard for dependency injection.
-- Here we have an environment (Config) that we pass around implicitly.

data Config = Config { appName :: String, debugMode :: Bool }

-- App is a type alias for a Reader monad with Config
type App a = Reader Config a

printConfig :: App String
printConfig = do
  -- I AM NOT DONE
  -- Use `asks` to get a specific field from the environment, or `ask` to get the whole env
  env <- ask
  return (appName env ++ " (Debug: " ++ show (debugMode env) ++ ")")

main :: IO ()
main = do
  let config = Config "HaskellingsApp" True
  -- runReader evaluates the Reader monad with the given environment
  putStrLn (runReader printConfig config)