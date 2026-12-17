import LightBlock
import HourRows1
import RowJoin01
import WindowLink01
import CacheSecond01
import PriceData1

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch01_098_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 98 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_098 : Covers01 1 matrixRows1 98 105 :=
  of_checked01 (d := 1) (start := 98) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_098_ok

private theorem batch01_105_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 105 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_105 : Covers01 1 matrixRows1 105 112 :=
  of_checked01 (d := 1) (start := 105) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_105_ok

private theorem batch01_112_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 112 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_112 : Covers01 1 matrixRows1 112 119 :=
  of_checked01 (d := 1) (start := 112) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_112_ok

private theorem batch01_119_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 119 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_119 : Covers01 1 matrixRows1 119 126 :=
  of_checked01 (d := 1) (start := 119) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_119_ok

private theorem batch01_126_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 126 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_126 : Covers01 1 matrixRows1 126 133 :=
  of_checked01 (d := 1) (start := 126) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_126_ok

private theorem batch01_133_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 133 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_133 : Covers01 1 matrixRows1 133 140 :=
  of_checked01 (d := 1) (start := 133) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_133_ok

private theorem batch01_140_ok :
    blockCheck01 matrixRows1 (reducedTarget 1 secondTable01) 140 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_140 : Covers01 1 matrixRows1 140 147 :=
  of_checked01 (d := 1) (start := 140) (n := 7) (reducedTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_140_ok

theorem rows01_098 : Covers01 1 matrixRows1 98 147 :=
  (join01_rows (join01_rows batch01_098 (join01_rows batch01_105 batch01_112)) (join01_rows (join01_rows batch01_119 batch01_126) (join01_rows batch01_133 batch01_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_098
