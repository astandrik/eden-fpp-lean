import RowJoin01
import WindowLink01
import CacheSecond08
import PriceData8

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch08_098_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 98 7 = true := by decide +kernel

private theorem batch08_098 : Covers01 8 matrixRows8 98 105 :=
  of_checked01 (d := 8) (start := 98) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_098_ok

private theorem batch08_105_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 105 7 = true := by decide +kernel

private theorem batch08_105 : Covers01 8 matrixRows8 105 112 :=
  of_checked01 (d := 8) (start := 105) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_105_ok

private theorem batch08_112_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 112 7 = true := by decide +kernel

private theorem batch08_112 : Covers01 8 matrixRows8 112 119 :=
  of_checked01 (d := 8) (start := 112) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_112_ok

private theorem batch08_119_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 119 7 = true := by decide +kernel

private theorem batch08_119 : Covers01 8 matrixRows8 119 126 :=
  of_checked01 (d := 8) (start := 119) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_119_ok

private theorem batch08_126_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 126 7 = true := by decide +kernel

private theorem batch08_126 : Covers01 8 matrixRows8 126 133 :=
  of_checked01 (d := 8) (start := 126) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_126_ok

private theorem batch08_133_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 133 7 = true := by decide +kernel

private theorem batch08_133 : Covers01 8 matrixRows8 133 140 :=
  of_checked01 (d := 8) (start := 133) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_133_ok

private theorem batch08_140_ok :
    blockCheck01 matrixRows8 (reducedTarget 8 secondTable08) 140 7 = true := by decide +kernel

private theorem batch08_140 : Covers01 8 matrixRows8 140 147 :=
  of_checked01 (d := 8) (start := 140) (n := 7) (reducedTarget_correct 8 secondTable08 secondTable08_eq)
    (by decide) batch08_140_ok

theorem rows08_098 : Covers01 8 matrixRows8 98 147 :=
  (join01_rows (join01_rows batch08_098 (join01_rows batch08_105 batch08_112)) (join01_rows (join01_rows batch08_119 batch08_126) (join01_rows batch08_133 batch08_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows08_098
