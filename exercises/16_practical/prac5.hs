module Main (main) where

splitOnComma :: String -> [String]
splitOnComma [] = [""]
splitOnComma s = case break (== ',') s of
  (word, ',':rest) -> word : splitOnComma rest
  (word, _)        -> [word]

parseCSV :: String -> [[String]]
parseCSV = map splitOnComma . lines

main :: IO ()
main = do
  -- I AM NOT DONE
  let csv = "name,age,city\nAlice,30,NYC\nBob,25,LA"
  print (parseCSV csv)
