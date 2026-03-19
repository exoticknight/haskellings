module Main (main) where

import Data.Either (either)

main :: IO ()
main = do
  -- I AM NOT DONE
  let e = Left "error" :: Either String Int
  print (either (\_ -> Nothing) Just e)
  let r = Right 42 :: Either String Int
  print (either (\_ -> Nothing) Just r)
