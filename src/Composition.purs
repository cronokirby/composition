module Composition
  ( Bounds
  , Color(..)
  , Drawing
  , sanzoWada
  , circle
  , renderToCanvas
  ) where

import Prelude

import Data.Number (pi)
import Effect (Effect)
import Effect.Exception (catchException, throwException)
import Graphics.Canvas as Canvas

type Bounds = { x0 :: Number, x1 :: Number, y0 :: Number, y1 :: Number }

newtype Color = Color String

sanzoWada :: { blue :: { cerulean :: Color, calamine :: Color } }
sanzoWada =
  { blue:
      { cerulean: Color "#0093A5"
      , calamine: Color "#78CDD0"
      }
  }

type Drawing = Canvas.Context2D -> Bounds -> Effect Unit

circle :: Color -> Drawing
circle (Color hex) ctx bounds = do
  let
    halfWidth = (bounds.x1 - bounds.x0) / 2.0
    halfHeight = (bounds.y1 - bounds.y0) / 2.0
  Canvas.setFillStyle ctx hex
  Canvas.fillPath ctx $
    Canvas.arc ctx
      { x: bounds.x0 + halfWidth
      , y: bounds.y0 + halfHeight
      , radius: min halfWidth halfHeight
      , start: 0.0
      , end: 2.0 * pi
      , useCounterClockwise: false
      }

renderToCanvas :: Canvas.CanvasElement -> Drawing -> Effect Unit
renderToCanvas canvas drawing = do
  width <- Canvas.getCanvasWidth canvas
  height <- Canvas.getCanvasHeight canvas
  ctx <- getContext2D canvas
  Canvas.save ctx
  catchException (\error -> Canvas.restore ctx *> throwException error) do
    Canvas.setTransform ctx { a: 1.0, b: 0.0, c: 0.0, d: 1.0, e: 0.0, f: 0.0 }
    drawing ctx { x0: 0.0, x1: width, y0: 0.0, y1: height }
  Canvas.restore ctx

foreign import getContext2D :: Canvas.CanvasElement -> Effect Canvas.Context2D
