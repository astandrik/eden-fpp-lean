import LightBlock
import HourRows2
import RowJoin01
import WindowLink01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_098_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 98 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_098 : Covers01 2 matrixRows2 98 105 :=
  of_checked01 (d := 2) (start := 98) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_098_ok

private theorem batch02_105_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 105 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_105 : Covers01 2 matrixRows2 105 112 :=
  of_checked01 (d := 2) (start := 105) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_105_ok

private theorem batch02_112_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 112 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_112 : Covers01 2 matrixRows2 112 119 :=
  of_checked01 (d := 2) (start := 112) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_112_ok

private theorem batch02_119_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 119 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_119 : Covers01 2 matrixRows2 119 126 :=
  of_checked01 (d := 2) (start := 119) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_119_ok

private theorem batch02_126_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 126 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_126 : Covers01 2 matrixRows2 126 133 :=
  of_checked01 (d := 2) (start := 126) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_126_ok

private theorem batch02_133_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 133 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_133 : Covers01 2 matrixRows2 133 140 :=
  of_checked01 (d := 2) (start := 133) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_133_ok

private theorem batch02_140_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 140 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_140 : Covers01 2 matrixRows2 140 147 :=
  of_checked01 (d := 2) (start := 140) (n := 7) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_140_ok

theorem rows02_098 : Covers01 2 matrixRows2 98 147 :=
  (join01_rows (join01_rows batch02_098 (join01_rows batch02_105 batch02_112)) (join01_rows (join01_rows batch02_119 batch02_126) (join01_rows batch02_133 batch02_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_098
