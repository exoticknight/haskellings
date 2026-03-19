module Main (main) where

import Data.List.Split (splitOn)

parseCSV :: String -> [[String]]
parseCSV = map (splitOn ",")

main :: IO ()
main = do
  -- I AM NOT DONE
  let csv = "name,age,city\nAlice,30,NYC\nBob,25,LA"
  print (parseCSV csv)
