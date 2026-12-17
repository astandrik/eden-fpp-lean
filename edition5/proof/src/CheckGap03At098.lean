import LightBlock
import HourRows3
import RowJoin01
import WindowLink01
import CacheSecond03
import PriceData3

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch03_098_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 98 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_098 : Covers01 3 matrixRows3 98 105 :=
  of_checked01 (d := 3) (start := 98) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_098_ok

private theorem batch03_105_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 105 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_105 : Covers01 3 matrixRows3 105 112 :=
  of_checked01 (d := 3) (start := 105) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_105_ok

private theorem batch03_112_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 112 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_112 : Covers01 3 matrixRows3 112 119 :=
  of_checked01 (d := 3) (start := 112) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_112_ok

private theorem batch03_119_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 119 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_119 : Covers01 3 matrixRows3 119 126 :=
  of_checked01 (d := 3) (start := 119) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_119_ok

private theorem batch03_126_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 126 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_126 : Covers01 3 matrixRows3 126 133 :=
  of_checked01 (d := 3) (start := 126) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_126_ok

private theorem batch03_133_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 133 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_133 : Covers01 3 matrixRows3 133 140 :=
  of_checked01 (d := 3) (start := 133) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_133_ok

private theorem batch03_140_ok :
    blockCheck01 matrixRows3 (reducedTarget 3 secondTable03) 140 7 = true := by
  rw [← lightBlock_eq fast_matrixRows3_eq]
  decide +kernel

private theorem batch03_140 : Covers01 3 matrixRows3 140 147 :=
  of_checked01 (d := 3) (start := 140) (n := 7) (reducedTarget_correct 3 secondTable03 secondTable03_eq)
    (by decide) batch03_140_ok

theorem rows03_098 : Covers01 3 matrixRows3 98 147 :=
  (join01_rows (join01_rows batch03_098 (join01_rows batch03_105 batch03_112)) (join01_rows (join01_rows batch03_119 batch03_126) (join01_rows batch03_133 batch03_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows03_098
