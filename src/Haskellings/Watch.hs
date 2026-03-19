module Haskellings.Watch (watchExercise) where

import Control.Concurrent (threadDelay)
import qualified Data.Text.IO as TIO
import Haskellings.Exercise (Exercise (..), Status (..))
import qualified Haskellings.Exercise as Exercise
import qualified Haskellings.Runner as Runner
import System.Directory (doesFileExist, getModificationTime)

watchExercise :: Exercise -> IO ()
watchExercise ex = do
  exists <- doesFileExist (exPath ex)
  if not exists
    then TIO.putStrLn "Exercise file not found."
    else do
      t0 <- getModificationTime (exPath ex)
      loop t0
 where
  loop lastTime = do
    threadDelay 800000
    t1 <- getModificationTime (exPath ex)
    if t1 == lastTime
      then loop lastTime
      else do
        st <- Exercise.status ex
        case st of
          Pending -> do
            TIO.putStrLn "Still not done (I AM NOT DONE is still present)."
            loop t1
          Done -> do
            r <- Runner.runExercise ex
            case r of
              Runner.Success -> TIO.putStrLn "Pass!"
              Runner.Failure msg -> do
                TIO.putStrLn "Fail:"
                TIO.putStrLn msg
                loop t1
