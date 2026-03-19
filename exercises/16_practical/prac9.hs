module Main (main) where

data Player = X | O | Empty
  deriving (Show, Eq)

type Board = [[Player]]

emptyBoard :: Board
emptyBoard = replicate 3 (replicate 3 Empty)

showBoard :: Board -> String
showBoard board = unlines (map showRow board)
  where
    showRow row = unwords (map showCell row)
    showCell Empty = "."
    showCell X = "X"
    showCell O = "O"

main :: IO ()
main = do
  -- I AM NOT DONE
  putStrLn "Tic-Tac-Toe Board:"
  putStr (showBoard emptyBoard)
