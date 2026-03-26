{-# LANGUAGE OverloadedStrings #-}
module Main (main) where

import qualified Data.Text as T
import qualified Data.Text.IO as TIO

main :: IO ()
main = do
  -- I AM NOT DONE
  -- Use OverloadedStrings to create Text values
  let t1 :: T.Text
      t1 = "Hello, "
      t2 :: T.Text
      t2 = "Text!"
  -- Use T.append to concatenate t1 and t2, then print it with TIO.putStrLn
  TIO.putStrLn (T.append t1 t2)