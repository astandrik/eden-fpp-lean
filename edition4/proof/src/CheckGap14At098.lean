import RowJoin01
import WindowLink01
import CacheSecond14
import PriceData14

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch14_098_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 98 7 = true := by decide +kernel

private theorem batch14_098 : Covers01 14 matrixRows14 98 105 :=
  of_checked01 (d := 14) (start := 98) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_098_ok

private theorem batch14_105_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 105 7 = true := by decide +kernel

private theorem batch14_105 : Covers01 14 matrixRows14 105 112 :=
  of_checked01 (d := 14) (start := 105) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_105_ok

private theorem batch14_112_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 112 7 = true := by decide +kernel

private theorem batch14_112 : Covers01 14 matrixRows14 112 119 :=
  of_checked01 (d := 14) (start := 112) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_112_ok

private theorem batch14_119_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 119 7 = true := by decide +kernel

private theorem batch14_119 : Covers01 14 matrixRows14 119 126 :=
  of_checked01 (d := 14) (start := 119) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_119_ok

private theorem batch14_126_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 126 7 = true := by decide +kernel

private theorem batch14_126 : Covers01 14 matrixRows14 126 133 :=
  of_checked01 (d := 14) (start := 126) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_126_ok

private theorem batch14_133_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 133 7 = true := by decide +kernel

private theorem batch14_133 : Covers01 14 matrixRows14 133 140 :=
  of_checked01 (d := 14) (start := 133) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_133_ok

private theorem batch14_140_ok :
    blockCheck01 matrixRows14 (reducedTarget 14 secondTable14) 140 7 = true := by decide +kernel

private theorem batch14_140 : Covers01 14 matrixRows14 140 147 :=
  of_checked01 (d := 14) (start := 140) (n := 7) (reducedTarget_correct 14 secondTable14 secondTable14_eq)
    (by decide) batch14_140_ok

theorem rows14_098 : Covers01 14 matrixRows14 98 147 :=
  (join01_rows (join01_rows batch14_098 (join01_rows batch14_105 batch14_112)) (join01_rows (join01_rows batch14_119 batch14_126) (join01_rows batch14_133 batch14_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows14_098
