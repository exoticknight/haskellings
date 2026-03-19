module Haskellings.CLI (main) where

import Control.Exception (SomeException, try)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import Haskellings.Exercise (Exercise (..), Status (..))
import qualified Haskellings.Exercise as Exercise
import qualified Haskellings.Runner as Runner
import qualified Haskellings.Watch as Watch
import System.Environment (getArgs)
import System.Exit (ExitCode (..), exitWith)

main :: IO ()
main = do
  args <- getArgs
  case args of
    [] -> printHelp
    ["help"] -> printHelp
    ["list"] -> cmdList
    ["verify"] -> cmdVerify
    ["watch"] -> cmdWatch
    ["run", name] -> cmdRun name
    ["hint", name] -> cmdHint name
    _ -> do
      TIO.putStrLn "Invalid arguments."
      printHelp
      exitWith (ExitFailure 2)

printHelp :: IO ()
printHelp =
  TIO.putStrLn $
    T.unlines
      [ "haskellings - learn Haskell by fixing small exercises"
      , ""
      , "Usage:"
      , "  cabal run haskellings -- <command>"
      , ""
      , "Commands:"
      , "  list              list all exercises and status"
      , "  run <name>         compile and run an exercise"
      , "  hint <name>        show a hint for an exercise"
      , "  verify            verify all exercises (must be all done)"
      , "  watch             watch the current pending exercise"
      ]

cmdList :: IO ()
cmdList = do
  exercises <- loadManifestOrExit
  statuses <- mapM Exercise.status exercises
  let rows = zip exercises statuses
  mapM_ printRow rows
 where
  printRow (ex, st) =
    TIO.putStrLn $
      T.intercalate
        " | "
        [ T.pack (exName ex)
        , T.pack (show (exMode ex))
        , case st of
            Done -> "done"
            Pending -> "pending"
        , T.pack (exPath ex)
        ]

cmdHint :: String -> IO ()
cmdHint name = do
  exercises <- loadManifestOrExit
  case Exercise.findByName name exercises of
    Nothing -> do
      TIO.putStrLn "Exercise not found."
      exitWith (ExitFailure 2)
    Just ex ->
      TIO.putStrLn (T.pack (exHint ex))

cmdRun :: String -> IO ()
cmdRun name = do
  exercises <- loadManifestOrExit
  case Exercise.findByName name exercises of
    Nothing -> do
      TIO.putStrLn "Exercise not found."
      exitWith (ExitFailure 2)
    Just ex -> do
      st <- Exercise.status ex
      case st of
        Pending -> do
          TIO.putStrLn "This exercise is not done yet (still contains I AM NOT DONE)."
          TIO.putStrLn (T.pack (exHint ex))
          exitWith (ExitFailure 1)
        Done -> do
          result <- Runner.runExercise ex
          case result of
            Runner.Success -> pure ()
            Runner.Failure msg -> do
              TIO.putStrLn msg
              exitWith (ExitFailure 1)

cmdVerify :: IO ()
cmdVerify = do
  exercises <- loadManifestOrExit
  failures <- Runner.verifyAll exercises
  case failures of
    [] -> TIO.putStrLn "All exercises passed!"
    _ -> do
      TIO.putStrLn "Some exercises failed:"
      mapM_ (TIO.putStrLn . ("- " <>)) failures
      exitWith (ExitFailure 1)

cmdWatch :: IO ()
cmdWatch = do
  exercises <- loadManifestOrExit
  e <- Exercise.firstPending exercises
  case e of
    Nothing -> TIO.putStrLn "All exercises are done."
    Just ex -> do
      TIO.putStrLn $ "Watching: " <> T.pack (exName ex) <> " (" <> T.pack (exPath ex) <> ")"
      r <- try (Watch.watchExercise ex) :: IO (Either SomeException ())
      case r of
        Left _ -> do
          TIO.putStrLn "Watch stopped."
          exitWith (ExitFailure 1)
        Right _ -> do
          cmdWatch

loadManifestOrExit :: IO [Exercise]
loadManifestOrExit = do
  loaded <- Exercise.loadManifest
  case loaded of
    Left err -> do
      TIO.putStrLn (T.pack err)
      exitWith (ExitFailure 2)
    Right exercises -> pure exercises
