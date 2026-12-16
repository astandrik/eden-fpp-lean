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


private theorem batch09_217_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 217 4 = true := by decide +kernel

private theorem batch09_217 : Covers01 9 matrixRows9 217 221 :=
  of_checked01 (d := 9) (start := 217) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_217_ok

private theorem batch09_221_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 221 4 = true := by decide +kernel

private theorem batch09_221 : Covers01 9 matrixRows9 221 225 :=
  of_checked01 (d := 9) (start := 221) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_221_ok

private theorem batch09_225_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 225 4 = true := by decide +kernel

private theorem batch09_225 : Covers01 9 matrixRows9 225 229 :=
  of_checked01 (d := 9) (start := 225) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_225_ok

private theorem batch09_229_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 229 4 = true := by decide +kernel

private theorem batch09_229 : Covers01 9 matrixRows9 229 233 :=
  of_checked01 (d := 9) (start := 229) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_229_ok

private theorem batch09_233_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 233 4 = true := by decide +kernel

private theorem batch09_233 : Covers01 9 matrixRows9 233 237 :=
  of_checked01 (d := 9) (start := 233) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_233_ok

private theorem batch09_237_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 237 4 = true := by decide +kernel

private theorem batch09_237 : Covers01 9 matrixRows9 237 241 :=
  of_checked01 (d := 9) (start := 237) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_237_ok

private theorem batch09_241_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 241 4 = true := by decide +kernel

private theorem batch09_241 : Covers01 9 matrixRows9 241 245 :=
  of_checked01 (d := 9) (start := 241) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_241_ok

private theorem batch09_245_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 245 4 = true := by decide +kernel

private theorem batch09_245 : Covers01 9 matrixRows9 245 249 :=
  of_checked01 (d := 9) (start := 245) (n := 4) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_245_ok

private theorem batch09_249_ok :
    blockCheck01 matrixRows9 (reducedTarget 9 secondTable09) 249 3 = true := by decide +kernel

private theorem batch09_249 : Covers01 9 matrixRows9 249 252 :=
  of_checked01 (d := 9) (start := 249) (n := 3) (reducedTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_249_ok

theorem rows09_217 : Covers01 9 matrixRows9 217 252 :=
  (join01_rows (join01_rows (join01_rows batch09_217 batch09_221) (join01_rows batch09_225 batch09_229)) (join01_rows (join01_rows batch09_233 batch09_237) (join01_rows batch09_241 (join01_rows batch09_245 batch09_249))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_217
