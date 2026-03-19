module Main (main) where

class Printable a where
  printIt :: a -> String

instance Printable Int where
  -- I AM NOT DONE

instance Printable Bool where
  -- I AM NOT DONE

main :: IO ()
main = do
  print (printIt 42)
  print (printIt True)
