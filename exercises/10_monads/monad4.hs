module Main (main) where

safeDiv :: Int -> Int -> Either String Int
safeDiv _ 0 = Left "Division by zero"
safeDiv x y = Right (x `div` y)

main :: IO ()
main = do
  -- I AM NOT DONE
  let result = do
        x <- safeDiv 10 2
        y <- safeDiv x 2
        return y
  print result
