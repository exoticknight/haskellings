module Main (main) where

import Data.Tuple (swap)
import Data.Bits (xor, (.&.), (.|.))

main :: IO ()
main = do
  -- I AM NOT DONE
  print (swap (1, 2))
  print (xor 5 3)
  print (5 .&. 3)
  print (5 .|. 3)
