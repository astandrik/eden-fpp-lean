import RowJoin01
import WindowLink01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_098_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 98 7 = true := by decide +kernel

private theorem batch07_098 : Covers01 7 matrixRows7 98 105 :=
  of_checked01 (d := 7) (start := 98) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_098_ok

private theorem batch07_105_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 105 7 = true := by decide +kernel

private theorem batch07_105 : Covers01 7 matrixRows7 105 112 :=
  of_checked01 (d := 7) (start := 105) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_105_ok

private theorem batch07_112_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 112 7 = true := by decide +kernel

private theorem batch07_112 : Covers01 7 matrixRows7 112 119 :=
  of_checked01 (d := 7) (start := 112) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_112_ok

private theorem batch07_119_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 119 7 = true := by decide +kernel

private theorem batch07_119 : Covers01 7 matrixRows7 119 126 :=
  of_checked01 (d := 7) (start := 119) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_119_ok

private theorem batch07_126_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 126 7 = true := by decide +kernel

private theorem batch07_126 : Covers01 7 matrixRows7 126 133 :=
  of_checked01 (d := 7) (start := 126) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_126_ok

private theorem batch07_133_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 133 7 = true := by decide +kernel

private theorem batch07_133 : Covers01 7 matrixRows7 133 140 :=
  of_checked01 (d := 7) (start := 133) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_133_ok

private theorem batch07_140_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 140 7 = true := by decide +kernel

private theorem batch07_140 : Covers01 7 matrixRows7 140 147 :=
  of_checked01 (d := 7) (start := 140) (n := 7) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_140_ok

theorem rows07_098 : Covers01 7 matrixRows7 98 147 :=
  (join01_rows (join01_rows batch07_098 (join01_rows batch07_105 batch07_112)) (join01_rows (join01_rows batch07_119 batch07_126) (join01_rows batch07_133 batch07_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_098
