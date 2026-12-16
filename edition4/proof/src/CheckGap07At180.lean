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


private theorem batch07_180_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 180 4 = true := by decide +kernel

private theorem batch07_180 : Covers01 7 matrixRows7 180 184 :=
  of_checked01 (d := 7) (start := 180) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_180_ok

private theorem batch07_184_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 184 4 = true := by decide +kernel

private theorem batch07_184 : Covers01 7 matrixRows7 184 188 :=
  of_checked01 (d := 7) (start := 184) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_184_ok

private theorem batch07_188_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 188 4 = true := by decide +kernel

private theorem batch07_188 : Covers01 7 matrixRows7 188 192 :=
  of_checked01 (d := 7) (start := 188) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_188_ok

private theorem batch07_192_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 192 4 = true := by decide +kernel

private theorem batch07_192 : Covers01 7 matrixRows7 192 196 :=
  of_checked01 (d := 7) (start := 192) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_192_ok

private theorem batch07_196_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 196 4 = true := by decide +kernel

private theorem batch07_196 : Covers01 7 matrixRows7 196 200 :=
  of_checked01 (d := 7) (start := 196) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_196_ok

private theorem batch07_200_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 200 4 = true := by decide +kernel

private theorem batch07_200 : Covers01 7 matrixRows7 200 204 :=
  of_checked01 (d := 7) (start := 200) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_200_ok

private theorem batch07_204_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 204 4 = true := by decide +kernel

private theorem batch07_204 : Covers01 7 matrixRows7 204 208 :=
  of_checked01 (d := 7) (start := 204) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_204_ok

private theorem batch07_208_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 208 4 = true := by decide +kernel

private theorem batch07_208 : Covers01 7 matrixRows7 208 212 :=
  of_checked01 (d := 7) (start := 208) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_208_ok

private theorem batch07_212_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 212 1 = true := by decide +kernel

private theorem batch07_212 : Covers01 7 matrixRows7 212 213 :=
  of_checked01 (d := 7) (start := 212) (n := 1) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_212_ok

theorem rows07_180 : Covers01 7 matrixRows7 180 213 :=
  (join01_rows (join01_rows (join01_rows batch07_180 batch07_184) (join01_rows batch07_188 batch07_192)) (join01_rows (join01_rows batch07_196 batch07_200) (join01_rows batch07_204 (join01_rows batch07_208 batch07_212))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_180
