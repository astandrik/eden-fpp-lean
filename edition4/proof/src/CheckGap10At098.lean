import RowJoin01
import WindowLink01
import CacheSecond10
import PriceData10

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch10_098_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 98 7 = true := by decide +kernel

private theorem batch10_098 : Covers01 10 matrixRows10 98 105 :=
  of_checked01 (d := 10) (start := 98) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_098_ok

private theorem batch10_105_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 105 7 = true := by decide +kernel

private theorem batch10_105 : Covers01 10 matrixRows10 105 112 :=
  of_checked01 (d := 10) (start := 105) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_105_ok

private theorem batch10_112_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 112 7 = true := by decide +kernel

private theorem batch10_112 : Covers01 10 matrixRows10 112 119 :=
  of_checked01 (d := 10) (start := 112) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_112_ok

private theorem batch10_119_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 119 7 = true := by decide +kernel

private theorem batch10_119 : Covers01 10 matrixRows10 119 126 :=
  of_checked01 (d := 10) (start := 119) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_119_ok

private theorem batch10_126_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 126 7 = true := by decide +kernel

private theorem batch10_126 : Covers01 10 matrixRows10 126 133 :=
  of_checked01 (d := 10) (start := 126) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_126_ok

private theorem batch10_133_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 133 7 = true := by decide +kernel

private theorem batch10_133 : Covers01 10 matrixRows10 133 140 :=
  of_checked01 (d := 10) (start := 133) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_133_ok

private theorem batch10_140_ok :
    blockCheck01 matrixRows10 (reducedTarget 10 secondTable10) 140 7 = true := by decide +kernel

private theorem batch10_140 : Covers01 10 matrixRows10 140 147 :=
  of_checked01 (d := 10) (start := 140) (n := 7) (reducedTarget_correct 10 secondTable10 secondTable10_eq)
    (by decide) batch10_140_ok

theorem rows10_098 : Covers01 10 matrixRows10 98 147 :=
  (join01_rows (join01_rows batch10_098 (join01_rows batch10_105 batch10_112)) (join01_rows (join01_rows batch10_119 batch10_126) (join01_rows batch10_133 batch10_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows10_098
