module Test.Main where

import Prelude

import Data.Array as Array
import Data.Foldable (all, any)
import Data.Traversable (traverse)
import Effect (Effect)
import Effect.Console (log)
import Effect.Random (random, randomBool, randomInt, randomRange)
import Test.Assert (assert, assertEqual)

main :: Effect Unit
main = do
  log "Effect.Random: random in [0.0, 1.0)"
  samples <- traverse (\_ -> random) (Array.range 1 200)
  assert $ all (\x -> x >= 0.0 && x < 1.0) samples
  assert $ any (_ < 0.5) samples
  assert $ any (_ >= 0.5) samples

  log "Effect.Random: randomInt bounds"
  ints <- traverse (\_ -> randomInt (-5) 5) (Array.range 1 200)
  assert $ all (\n -> n >= (-5) && n <= 5) ints
  assert $ any (_ < 0) ints
  assert $ any (_ > 0) ints

  same <- randomInt 7 7
  assertEqual { expected: 7, actual: same }

  log "Effect.Random: randomRange bounds"
  ranges <- traverse (\_ -> randomRange 10.0 20.0) (Array.range 1 200)
  assert $ all (\x -> x >= 10.0 && x < 20.0) ranges

  log "Effect.Random: randomBool"
  bools <- traverse (\_ -> randomBool) (Array.range 1 100)
  assert $ any identity bools
  assert $ any not bools

  log "All Effect.Random tests passed."
