import LightBlock
import HourRows0
import RowJoin01
import WindowLink01
import CacheSecond00
import PriceData0

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch00_098_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 98 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_098 : Covers01 0 matrixRows0 98 105 :=
  of_checked01 (d := 0) (start := 98) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_098_ok

private theorem batch00_105_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 105 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_105 : Covers01 0 matrixRows0 105 112 :=
  of_checked01 (d := 0) (start := 105) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_105_ok

private theorem batch00_112_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 112 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_112 : Covers01 0 matrixRows0 112 119 :=
  of_checked01 (d := 0) (start := 112) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_112_ok

private theorem batch00_119_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 119 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_119 : Covers01 0 matrixRows0 119 126 :=
  of_checked01 (d := 0) (start := 119) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_119_ok

private theorem batch00_126_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 126 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_126 : Covers01 0 matrixRows0 126 133 :=
  of_checked01 (d := 0) (start := 126) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_126_ok

private theorem batch00_133_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 133 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_133 : Covers01 0 matrixRows0 133 140 :=
  of_checked01 (d := 0) (start := 133) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_133_ok

private theorem batch00_140_ok :
    blockCheck01 matrixRows0 (reducedTarget 0 secondTable00) 140 7 = true := by
  rw [← lightBlock_eq fast_matrixRows0_eq]
  decide +kernel

private theorem batch00_140 : Covers01 0 matrixRows0 140 147 :=
  of_checked01 (d := 0) (start := 140) (n := 7) (reducedTarget_correct 0 secondTable00 secondTable00_eq)
    (by decide) batch00_140_ok

theorem rows00_098 : Covers01 0 matrixRows0 98 147 :=
  (join01_rows (join01_rows batch00_098 (join01_rows batch00_105 batch00_112)) (join01_rows (join01_rows batch00_119 batch00_126) (join01_rows batch00_133 batch00_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows00_098
