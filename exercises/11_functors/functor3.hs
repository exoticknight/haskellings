module Main (main) where

main :: IO ()
main = do
  -- I AM NOT DONE
  let fmapId = fmap id (Just 5)
  let idResult = id (Just 5)
  print (fmapId == idResult)
