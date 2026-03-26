{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE RecordWildCards #-}

module Main (main) where

import Control.Monad.Reader
import Control.Monad (when)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO

-- A more realistic practical example: A simple CLI app architecture
-- using ReaderT over IO to pass configuration, and using Data.Text for strings.

data AppConfig = AppConfig
  { verbosity :: Int
  , appName   :: T.Text
  }

type App a = ReaderT AppConfig IO a

logMsg :: Int -> T.Text -> App ()
logMsg level msg = do
  -- I AM NOT DONE
  -- Use `ask` to get the config, check if `verbosity` >= `level`.
  -- If so, print the `appName` and `msg` using `liftIO . TIO.putStrLn`.
  -- Hint: liftIO allows you to run IO actions inside ReaderT.
  AppConfig{..} <- ask
  when (verbosity >= level) $ do
    liftIO $ TIO.putStrLn $ "[" <> appName <> "] " <> msg

main :: IO ()
main = do
  let config = AppConfig { verbosity = 2, appName = "MyApp" }
  runReaderT (logMsg 1 "This is a normal log" >> logMsg 3 "This debug log should be hidden") config