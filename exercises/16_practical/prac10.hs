module Main (main) where

import Data.List (isPrefixOf)

data Element = Header | Paragraph | ListItem | Unknown
  deriving (Show, Eq)

parseLine :: String -> Element
parseLine s
  | "# " `isPrefixOf` s = Header
  | "- " `isPrefixOf` s = ListItem
  | not (null s) = Paragraph
  | otherwise = Unknown

parseMarkdown :: String -> [Element]
parseMarkdown = map parseLine . lines

main :: IO ()
main = do
  -- I AM NOT DONE
  let md = "# Title\nSome paragraph\n- Item 1\n- Item 2"
  print (parseMarkdown md)
