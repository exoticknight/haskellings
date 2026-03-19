module Main (main) where
import qualified Data.Text as T
import Haskellings.Exercise (Exercise (..), ExerciseMode (..), Status (..))
import qualified Haskellings.Exercise as Exercise
import System.Directory (createDirectoryIfMissing, doesFileExist, removeFile)
import System.Exit (exitFailure)
import System.FilePath ((</>))

main :: IO ()
main = do
  testFindByName
  testStatus
  testParseManifest
  putStrLn "ok"

testFindByName :: IO ()
testFindByName = do
  let ex1 = Exercise "variables1" "a.hs" Compile "h1"
      ex2 = Exercise "types1" "b.hs" Run "h2"
  assertBool "findByName should find existing exercise" $
    fmap exName (Exercise.findByName "types1" [ex1, ex2]) == Just "types1"
  assertBool "findByName should return Nothing for missing exercise" $
    maybe True (const False) (Exercise.findByName "missing" [ex1, ex2])

testStatus :: IO ()
testStatus = do
  let dir = ".haskellings" </> "test-temp"
      pendingPath = dir </> "pending.hs"
      donePath = dir </> "done.hs"
      missingPath = dir </> "missing.hs"
  createDirectoryIfMissing True dir
  writeFile pendingPath "-- I AM NOT DONE"
  writeFile donePath "main = putStrLn \"done\""

  stPending <- Exercise.status (Exercise "pending" pendingPath Compile "")
  stDone <- Exercise.status (Exercise "done" donePath Run "")
  stMissing <- Exercise.status (Exercise "missing" missingPath Compile "")

  assertBool "status should be Pending when marker exists" $ stPending == Pending
  assertBool "status should be Done without marker" $ stDone == Done
  assertBool "status should be Pending for missing file" $ stMissing == Pending

  removeIfExists pendingPath
  removeIfExists donePath

testParseManifest :: IO ()
testParseManifest = do
  let okManifest = T.pack "a\ta.hs\tcompile\thint"
      badManifest = T.pack "a\ta.hs\tbadmode\thint"
  assertBool "parseManifest should parse valid rows" $
    case Exercise.parseManifest okManifest of
      Right [ex] -> exName ex == "a" && exMode ex == Compile
      _ -> False
  assertBool "parseManifest should reject invalid mode" $
    case Exercise.parseManifest badManifest of
      Left _ -> True
      Right _ -> False

assertBool :: String -> Bool -> IO ()
assertBool msg ok =
  if ok
    then pure ()
    else do
      putStrLn msg
      exitFailure

removeIfExists :: FilePath -> IO ()
removeIfExists p = do
  exists <- doesFileExist p
  if exists
    then removeFile p
    else pure ()
