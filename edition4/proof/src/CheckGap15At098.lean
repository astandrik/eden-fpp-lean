import RowJoin01
import WindowLink01
import CacheSecond15
import PriceData15

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch15_098_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 98 7 = true := by decide +kernel

private theorem batch15_098 : Covers01 15 matrixRows15 98 105 :=
  of_checked01 (d := 15) (start := 98) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_098_ok

private theorem batch15_105_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 105 7 = true := by decide +kernel

private theorem batch15_105 : Covers01 15 matrixRows15 105 112 :=
  of_checked01 (d := 15) (start := 105) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_105_ok

private theorem batch15_112_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 112 7 = true := by decide +kernel

private theorem batch15_112 : Covers01 15 matrixRows15 112 119 :=
  of_checked01 (d := 15) (start := 112) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_112_ok

private theorem batch15_119_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 119 7 = true := by decide +kernel

private theorem batch15_119 : Covers01 15 matrixRows15 119 126 :=
  of_checked01 (d := 15) (start := 119) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_119_ok

private theorem batch15_126_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 126 7 = true := by decide +kernel

private theorem batch15_126 : Covers01 15 matrixRows15 126 133 :=
  of_checked01 (d := 15) (start := 126) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_126_ok

private theorem batch15_133_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 133 7 = true := by decide +kernel

private theorem batch15_133 : Covers01 15 matrixRows15 133 140 :=
  of_checked01 (d := 15) (start := 133) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_133_ok

private theorem batch15_140_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 140 7 = true := by decide +kernel

private theorem batch15_140 : Covers01 15 matrixRows15 140 147 :=
  of_checked01 (d := 15) (start := 140) (n := 7) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_140_ok

theorem rows15_098 : Covers01 15 matrixRows15 98 147 :=
  (join01_rows (join01_rows batch15_098 (join01_rows batch15_105 batch15_112)) (join01_rows (join01_rows batch15_119 batch15_126) (join01_rows batch15_133 batch15_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_098
