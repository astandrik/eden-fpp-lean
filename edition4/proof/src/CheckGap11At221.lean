import RowJoin01
import WindowLink01
import CacheSecond11
import PriceData11

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch11_221_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 221 4 = true := by decide +kernel

private theorem batch11_221 : Covers01 11 matrixRows11 221 225 :=
  of_checked01 (d := 11) (start := 221) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_221_ok

private theorem batch11_225_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 225 4 = true := by decide +kernel

private theorem batch11_225 : Covers01 11 matrixRows11 225 229 :=
  of_checked01 (d := 11) (start := 225) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_225_ok

private theorem batch11_229_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 229 4 = true := by decide +kernel

private theorem batch11_229 : Covers01 11 matrixRows11 229 233 :=
  of_checked01 (d := 11) (start := 229) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_229_ok

private theorem batch11_233_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 233 4 = true := by decide +kernel

private theorem batch11_233 : Covers01 11 matrixRows11 233 237 :=
  of_checked01 (d := 11) (start := 233) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_233_ok

private theorem batch11_237_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 237 4 = true := by decide +kernel

private theorem batch11_237 : Covers01 11 matrixRows11 237 241 :=
  of_checked01 (d := 11) (start := 237) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_237_ok

private theorem batch11_241_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 241 4 = true := by decide +kernel

private theorem batch11_241 : Covers01 11 matrixRows11 241 245 :=
  of_checked01 (d := 11) (start := 241) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_241_ok

private theorem batch11_245_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 245 4 = true := by decide +kernel

private theorem batch11_245 : Covers01 11 matrixRows11 245 249 :=
  of_checked01 (d := 11) (start := 245) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_245_ok

private theorem batch11_249_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 249 4 = true := by decide +kernel

private theorem batch11_249 : Covers01 11 matrixRows11 249 253 :=
  of_checked01 (d := 11) (start := 249) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_249_ok

private theorem batch11_253_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 253 4 = true := by decide +kernel

private theorem batch11_253 : Covers01 11 matrixRows11 253 257 :=
  of_checked01 (d := 11) (start := 253) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_253_ok

private theorem batch11_257_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 257 1 = true := by decide +kernel

private theorem batch11_257 : Covers01 11 matrixRows11 257 258 :=
  of_checked01 (d := 11) (start := 257) (n := 1) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_257_ok

theorem rows11_221 : Covers01 11 matrixRows11 221 258 :=
  (join01_rows (join01_rows (join01_rows batch11_221 batch11_225) (join01_rows batch11_229 (join01_rows batch11_233 batch11_237))) (join01_rows (join01_rows batch11_241 batch11_245) (join01_rows batch11_249 (join01_rows batch11_253 batch11_257))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_221
