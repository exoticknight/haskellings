module Main (main) where

import qualified Data.Map as M
import Data.Map (Map)
import qualified Data.List as L

main :: IO ()
main = do
  -- I AM NOT DONE
  let m = M.fromList [("a", 1), ("b", 2)] :: Map String Int
  print (M.lookup "a" m)
  print (L.sort [3,1,4])
