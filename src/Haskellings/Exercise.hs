module Haskellings.Exercise
  ( Exercise (..)
  , ExerciseMode (..)
  , Status (..)
  , loadManifest
  , parseManifest
  , status
  , findByName
  , firstPending
  )
where

import Data.List (find)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import System.Directory (doesFileExist)

data ExerciseMode = Compile | Run deriving (Eq)

instance Show ExerciseMode where
  show Compile = "compile"
  show Run = "run"

data Exercise = Exercise
  { exName :: String
  , exPath :: FilePath
  , exMode :: ExerciseMode
  , exHint :: String
  }

data Status = Pending | Done deriving (Eq, Show)

manifestPath :: FilePath
manifestPath = "exercises/manifest.tsv"

loadManifest :: IO (Either String [Exercise])
loadManifest = do
  exists <- doesFileExist manifestPath
  if not exists
    then pure (Right [])
    else do
      raw <- TIO.readFile manifestPath
      pure (parseManifest raw)

parseManifest :: T.Text -> Either String [Exercise]
parseManifest raw =
  let ls = filter (not . isIgnorable) (T.lines raw)
   in traverse parseLine (zip [1 ..] ls)
 where
  isIgnorable t =
    let s = T.strip t
     in T.null s || T.isPrefixOf "#" s

  parseLine (lineNo, t) =
    case T.splitOn "\t" t of
      (name : path : mode : hintParts) ->
        case parseMode lineNo (T.strip mode) of
          Left err -> Left err
          Right exMode ->
            Right
              Exercise
                { exName = T.unpack (T.strip name)
                , exPath = T.unpack (T.strip path)
                , exMode = exMode
                , exHint = T.unpack (T.strip (T.intercalate "\t" hintParts))
                }
      _ -> Left ("manifest.tsv line " <> show lineNo <> ": expected at least 3 columns (name\\tpath\\tmode)")

  parseMode lineNo "compile" = Right Compile
  parseMode lineNo "run" = Right Run
  parseMode lineNo badMode =
    Left ("manifest.tsv line " <> show lineNo <> ": invalid mode " <> show (T.unpack badMode) <> ", expected compile or run")

status :: Exercise -> IO Status
status ex = do
  exists <- doesFileExist (exPath ex)
  if not exists
    then pure Pending
    else do
      txt <- TIO.readFile (exPath ex)
      if "I AM NOT DONE" `T.isInfixOf` txt
        then pure Pending
        else pure Done

findByName :: String -> [Exercise] -> Maybe Exercise
findByName name = find (\e -> exName e == name)

firstPending :: [Exercise] -> IO (Maybe Exercise)
firstPending [] = pure Nothing
firstPending (x : xs) = do
  st <- status x
  case st of
    Pending -> pure (Just x)
    Done -> firstPending xs
