import RowJoin01
import WindowLink01
import CacheSecond04
import PriceData4

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch04_098_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 98 7 = true := by decide +kernel

private theorem batch04_098 : Covers01 4 matrixRows4 98 105 :=
  of_checked01 (d := 4) (start := 98) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_098_ok

private theorem batch04_105_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 105 7 = true := by decide +kernel

private theorem batch04_105 : Covers01 4 matrixRows4 105 112 :=
  of_checked01 (d := 4) (start := 105) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_105_ok

private theorem batch04_112_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 112 7 = true := by decide +kernel

private theorem batch04_112 : Covers01 4 matrixRows4 112 119 :=
  of_checked01 (d := 4) (start := 112) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_112_ok

private theorem batch04_119_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 119 7 = true := by decide +kernel

private theorem batch04_119 : Covers01 4 matrixRows4 119 126 :=
  of_checked01 (d := 4) (start := 119) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_119_ok

private theorem batch04_126_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 126 7 = true := by decide +kernel

private theorem batch04_126 : Covers01 4 matrixRows4 126 133 :=
  of_checked01 (d := 4) (start := 126) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_126_ok

private theorem batch04_133_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 133 7 = true := by decide +kernel

private theorem batch04_133 : Covers01 4 matrixRows4 133 140 :=
  of_checked01 (d := 4) (start := 133) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_133_ok

private theorem batch04_140_ok :
    blockCheck01 matrixRows4 (reducedTarget 4 secondTable04) 140 7 = true := by decide +kernel

private theorem batch04_140 : Covers01 4 matrixRows4 140 147 :=
  of_checked01 (d := 4) (start := 140) (n := 7) (reducedTarget_correct 4 secondTable04 secondTable04_eq)
    (by decide) batch04_140_ok

theorem rows04_098 : Covers01 4 matrixRows4 98 147 :=
  (join01_rows (join01_rows batch04_098 (join01_rows batch04_105 batch04_112)) (join01_rows (join01_rows batch04_119 batch04_126) (join01_rows batch04_133 batch04_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows04_098
