import RowJoin01
import WindowLink01
import CacheSecond06
import PriceData6

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch06_098_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 98 7 = true := by decide +kernel

private theorem batch06_098 : Covers01 6 matrixRows6 98 105 :=
  of_checked01 (d := 6) (start := 98) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_098_ok

private theorem batch06_105_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 105 7 = true := by decide +kernel

private theorem batch06_105 : Covers01 6 matrixRows6 105 112 :=
  of_checked01 (d := 6) (start := 105) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_105_ok

private theorem batch06_112_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 112 7 = true := by decide +kernel

private theorem batch06_112 : Covers01 6 matrixRows6 112 119 :=
  of_checked01 (d := 6) (start := 112) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_112_ok

private theorem batch06_119_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 119 7 = true := by decide +kernel

private theorem batch06_119 : Covers01 6 matrixRows6 119 126 :=
  of_checked01 (d := 6) (start := 119) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_119_ok

private theorem batch06_126_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 126 7 = true := by decide +kernel

private theorem batch06_126 : Covers01 6 matrixRows6 126 133 :=
  of_checked01 (d := 6) (start := 126) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_126_ok

private theorem batch06_133_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 133 7 = true := by decide +kernel

private theorem batch06_133 : Covers01 6 matrixRows6 133 140 :=
  of_checked01 (d := 6) (start := 133) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_133_ok

private theorem batch06_140_ok :
    blockCheck01 matrixRows6 (reducedTarget 6 secondTable06) 140 7 = true := by decide +kernel

private theorem batch06_140 : Covers01 6 matrixRows6 140 147 :=
  of_checked01 (d := 6) (start := 140) (n := 7) (reducedTarget_correct 6 secondTable06 secondTable06_eq)
    (by decide) batch06_140_ok

theorem rows06_098 : Covers01 6 matrixRows6 98 147 :=
  (join01_rows (join01_rows batch06_098 (join01_rows batch06_105 batch06_112)) (join01_rows (join01_rows batch06_119 batch06_126) (join01_rows batch06_133 batch06_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows06_098
