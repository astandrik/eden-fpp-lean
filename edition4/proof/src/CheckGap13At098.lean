import RowJoin01
import WindowLink01
import CacheSecond13
import PriceData13

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch13_098_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 98 7 = true := by decide +kernel

private theorem batch13_098 : Covers01 13 matrixRows13 98 105 :=
  of_checked01 (d := 13) (start := 98) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_098_ok

private theorem batch13_105_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 105 7 = true := by decide +kernel

private theorem batch13_105 : Covers01 13 matrixRows13 105 112 :=
  of_checked01 (d := 13) (start := 105) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_105_ok

private theorem batch13_112_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 112 7 = true := by decide +kernel

private theorem batch13_112 : Covers01 13 matrixRows13 112 119 :=
  of_checked01 (d := 13) (start := 112) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_112_ok

private theorem batch13_119_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 119 7 = true := by decide +kernel

private theorem batch13_119 : Covers01 13 matrixRows13 119 126 :=
  of_checked01 (d := 13) (start := 119) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_119_ok

private theorem batch13_126_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 126 7 = true := by decide +kernel

private theorem batch13_126 : Covers01 13 matrixRows13 126 133 :=
  of_checked01 (d := 13) (start := 126) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_126_ok

private theorem batch13_133_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 133 7 = true := by decide +kernel

private theorem batch13_133 : Covers01 13 matrixRows13 133 140 :=
  of_checked01 (d := 13) (start := 133) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_133_ok

private theorem batch13_140_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 140 7 = true := by decide +kernel

private theorem batch13_140 : Covers01 13 matrixRows13 140 147 :=
  of_checked01 (d := 13) (start := 140) (n := 7) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_140_ok

theorem rows13_098 : Covers01 13 matrixRows13 98 147 :=
  (join01_rows (join01_rows batch13_098 (join01_rows batch13_105 batch13_112)) (join01_rows (join01_rows batch13_119 batch13_126) (join01_rows batch13_133 batch13_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_098
