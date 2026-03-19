module Main (main) where

data ParseError = UnexpectedChar Char | UnexpectedEnd | CustomError String
  deriving (Show)

parseDigit :: Char -> Either ParseError Int
parseDigit c
  | c >= '0' && c <= '9' = Right (read [c])
  | otherwise = Left (UnexpectedChar c)

main :: IO ()
main = do
  -- I AM NOT DONE
  print (parseDigit '5')
  print (parseDigit 'x')
