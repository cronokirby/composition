module Demo.Circles (main) where

import Prelude

import Composition (circle, renderToCanvas, sanzoWada)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Exception (throw)
import Graphics.Canvas (getCanvasElementById)

main :: Effect Unit
main = do
  canvas <- getCanvasElementById "circles"
  case canvas of
    Nothing -> throw "Demo canvas is missing."
    Just element -> renderToCanvas element (circle sanzoWada.blue.calamine)
