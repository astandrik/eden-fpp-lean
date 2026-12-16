import RowJoin01
import WindowLink01
import CacheSecond16
import PriceData16

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch16_098_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 98 7 = true := by decide +kernel

private theorem batch16_098 : Covers01 16 matrixRows16 98 105 :=
  of_checked01 (d := 16) (start := 98) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_098_ok

private theorem batch16_105_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 105 7 = true := by decide +kernel

private theorem batch16_105 : Covers01 16 matrixRows16 105 112 :=
  of_checked01 (d := 16) (start := 105) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_105_ok

private theorem batch16_112_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 112 7 = true := by decide +kernel

private theorem batch16_112 : Covers01 16 matrixRows16 112 119 :=
  of_checked01 (d := 16) (start := 112) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_112_ok

private theorem batch16_119_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 119 7 = true := by decide +kernel

private theorem batch16_119 : Covers01 16 matrixRows16 119 126 :=
  of_checked01 (d := 16) (start := 119) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_119_ok

private theorem batch16_126_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 126 7 = true := by decide +kernel

private theorem batch16_126 : Covers01 16 matrixRows16 126 133 :=
  of_checked01 (d := 16) (start := 126) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_126_ok

private theorem batch16_133_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 133 7 = true := by decide +kernel

private theorem batch16_133 : Covers01 16 matrixRows16 133 140 :=
  of_checked01 (d := 16) (start := 133) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_133_ok

private theorem batch16_140_ok :
    blockCheck01 matrixRows16 (reducedTarget 16 secondTable16) 140 7 = true := by decide +kernel

private theorem batch16_140 : Covers01 16 matrixRows16 140 147 :=
  of_checked01 (d := 16) (start := 140) (n := 7) (reducedTarget_correct 16 secondTable16 secondTable16_eq)
    (by decide) batch16_140_ok

theorem rows16_098 : Covers01 16 matrixRows16 98 147 :=
  (join01_rows (join01_rows batch16_098 (join01_rows batch16_105 batch16_112)) (join01_rows (join01_rows batch16_119 batch16_126) (join01_rows batch16_133 batch16_140)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows16_098
