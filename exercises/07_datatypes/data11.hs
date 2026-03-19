module Main (main) where

data List a = Nil | Cons a (List a) deriving (Show)

len :: List a -> Int
len -- I AM NOT DONE

main :: IO ()
main = print (len (Cons 1 (Cons 2 (Cons 3 Nil)))))
