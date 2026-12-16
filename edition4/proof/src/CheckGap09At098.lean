import RowJoin01
import WindowLink01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_098_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 98 7 = true := by decide +kernel

private theorem batch09_098 : Covers01 9 matrixRows9 98 105 :=
  of_checked01 (d := 9) (start := 98) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_098_ok

private theorem batch09_105_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 105 7 = true := by decide +kernel

private theorem batch09_105 : Covers01 9 matrixRows9 105 112 :=
  of_checked01 (d := 9) (start := 105) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_105_ok

private theorem batch09_112_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 112 7 = true := by decide +kernel

private theorem batch09_112 : Covers01 9 matrixRows9 112 119 :=
  of_checked01 (d := 9) (start := 112) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_112_ok

private theorem batch09_119_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 119 7 = true := by decide +kernel

private theorem batch09_119 : Covers01 9 matrixRows9 119 126 :=
  of_checked01 (d := 9) (start := 119) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_119_ok

private theorem batch09_126_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 126 7 = true := by decide +kernel

private theorem batch09_126 : Covers01 9 matrixRows9 126 133 :=
  of_checked01 (d := 9) (start := 126) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_126_ok

private theorem batch09_133_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 133 7 = true := by decide +kernel

private theorem batch09_133 : Covers01 9 matrixRows9 133 140 :=
  of_checked01 (d := 9) (start := 133) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_133_ok

private theorem batch09_140_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 140 7 = true := by decide +kernel

private theorem batch09_140 : Covers01 9 matrixRows9 140 147 :=
  of_checked01 (d := 9) (start := 140) (n := 7) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_140_ok

theorem rows09_098 : Covers01 9 matrixRows9 98 147 :=
  (join01_rows (join01_rows batch09_098 (join01_rows batch09_105 batch09_112)) (join01_rows (join01_rows batch09_119 batch09_126) (join01_rows batch09_133 batch09_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_098
