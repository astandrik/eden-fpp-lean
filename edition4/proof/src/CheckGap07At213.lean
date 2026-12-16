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


private theorem batch07_213_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 213 4 = true := by decide +kernel

private theorem batch07_213 : Covers01 7 matrixRows7 213 217 :=
  of_checked01 (d := 7) (start := 213) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_213_ok

private theorem batch07_217_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 217 4 = true := by decide +kernel

private theorem batch07_217 : Covers01 7 matrixRows7 217 221 :=
  of_checked01 (d := 7) (start := 217) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_217_ok

private theorem batch07_221_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 221 4 = true := by decide +kernel

private theorem batch07_221 : Covers01 7 matrixRows7 221 225 :=
  of_checked01 (d := 7) (start := 221) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_221_ok

private theorem batch07_225_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 225 4 = true := by decide +kernel

private theorem batch07_225 : Covers01 7 matrixRows7 225 229 :=
  of_checked01 (d := 7) (start := 225) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_225_ok

private theorem batch07_229_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 229 4 = true := by decide +kernel

private theorem batch07_229 : Covers01 7 matrixRows7 229 233 :=
  of_checked01 (d := 7) (start := 229) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_229_ok

private theorem batch07_233_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 233 4 = true := by decide +kernel

private theorem batch07_233 : Covers01 7 matrixRows7 233 237 :=
  of_checked01 (d := 7) (start := 233) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_233_ok

private theorem batch07_237_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 237 4 = true := by decide +kernel

private theorem batch07_237 : Covers01 7 matrixRows7 237 241 :=
  of_checked01 (d := 7) (start := 237) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_237_ok

private theorem batch07_241_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 241 4 = true := by decide +kernel

private theorem batch07_241 : Covers01 7 matrixRows7 241 245 :=
  of_checked01 (d := 7) (start := 241) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_241_ok

private theorem batch07_245_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 245 1 = true := by decide +kernel

private theorem batch07_245 : Covers01 7 matrixRows7 245 246 :=
  of_checked01 (d := 7) (start := 245) (n := 1) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_245_ok

theorem rows07_213 : Covers01 7 matrixRows7 213 246 :=
  (join01_rows (join01_rows (join01_rows batch07_213 batch07_217) (join01_rows batch07_221 batch07_225)) (join01_rows (join01_rows batch07_229 batch07_233) (join01_rows batch07_237 (join01_rows batch07_241 batch07_245))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_213
