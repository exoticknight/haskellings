module Haskellings.Runner
  ( RunResult (..)
  , runExercise
  , verifyAll
  )
where

import Control.Monad (forM)
import qualified Data.Text as T
import Haskellings.Exercise (Exercise (..), ExerciseMode (..), Status (..))
import qualified Haskellings.Exercise as Exercise
import System.Directory (createDirectoryIfMissing, doesFileExist)
import System.Exit (ExitCode (..))
import System.FilePath (takeBaseName, (<.>), (</>))
import System.Process (readCreateProcessWithExitCode, shell)

data RunResult = Success | Failure T.Text

verifyAll :: [Exercise] -> IO [T.Text]
verifyAll exercises = do
  failures <- forM exercises $ \ex -> do
    st <- Exercise.status ex
    case st of
      Pending ->
        pure $ Just (T.pack (exName ex) <> ": not done yet (remove I AM NOT DONE)")
      Done -> do
        r <- runExercise ex
        case r of
          Success -> pure Nothing
          Failure msg -> pure $ Just (T.pack (exName ex) <> ": " <> msg)
  pure [f | Just f <- failures]

runExercise :: Exercise -> IO RunResult
runExercise ex = do
  exists <- doesFileExist (exPath ex)
  if not exists
    then pure (Failure "exercise file not found")
    else do
      createDirectoryIfMissing True buildDir
      let exePath = buildDir </> takeBaseName (exPath ex) <.> "exe"
      compileResult <- compile (exPath ex) exePath
      case compileResult of
        Failure msg -> pure (Failure msg)
        Success ->
          case exMode ex of
            Compile -> pure Success
            Run -> runExe exePath
 where
  buildDir = ".haskellings" </> "build"

compile :: FilePath -> FilePath -> IO RunResult
compile source outExe = do
  let cmd =
        "ghc -v0 -fforce-recomp -Wall -Werror "
          <> show source
          <> " -o "
          <> show outExe
  (ec, stdout, stderr) <- readCreateProcessWithExitCode (shell cmd) ""
  case ec of
    ExitSuccess -> pure Success
    ExitFailure _ ->
      pure $ Failure (T.pack (trim (stdout <> stderr)))

runExe :: FilePath -> IO RunResult
runExe exePath = do
  let cmd = show exePath
  (ec, stdout, stderr) <- readCreateProcessWithExitCode (shell cmd) ""
  case ec of
    ExitSuccess -> pure Success
    ExitFailure _ -> pure $ Failure (T.pack (trim (stdout <> stderr)))

trim :: String -> String
trim = T.unpack . T.strip . T.pack
