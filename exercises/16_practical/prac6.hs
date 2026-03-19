module Main (main) where

import System.Directory (listDirectory)
import System.FilePath ((</>))

listFiles :: FilePath -> IO [FilePath]
listFiles dir = do
  names <- listDirectory dir
  return (map (dir </>) names)

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Listing current directory:"
  files <- listFiles "."
  mapM_ putStrLn files
