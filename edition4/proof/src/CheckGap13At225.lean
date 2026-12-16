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


private theorem batch13_225_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 225 4 = true := by decide +kernel

private theorem batch13_225 : Covers01 13 matrixRows13 225 229 :=
  of_checked01 (d := 13) (start := 225) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_225_ok

private theorem batch13_229_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 229 4 = true := by decide +kernel

private theorem batch13_229 : Covers01 13 matrixRows13 229 233 :=
  of_checked01 (d := 13) (start := 229) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_229_ok

private theorem batch13_233_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 233 4 = true := by decide +kernel

private theorem batch13_233 : Covers01 13 matrixRows13 233 237 :=
  of_checked01 (d := 13) (start := 233) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_233_ok

private theorem batch13_237_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 237 4 = true := by decide +kernel

private theorem batch13_237 : Covers01 13 matrixRows13 237 241 :=
  of_checked01 (d := 13) (start := 237) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_237_ok

private theorem batch13_241_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 241 4 = true := by decide +kernel

private theorem batch13_241 : Covers01 13 matrixRows13 241 245 :=
  of_checked01 (d := 13) (start := 241) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_241_ok

private theorem batch13_245_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 245 4 = true := by decide +kernel

private theorem batch13_245 : Covers01 13 matrixRows13 245 249 :=
  of_checked01 (d := 13) (start := 245) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_245_ok

private theorem batch13_249_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 249 4 = true := by decide +kernel

private theorem batch13_249 : Covers01 13 matrixRows13 249 253 :=
  of_checked01 (d := 13) (start := 249) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_249_ok

private theorem batch13_253_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 253 4 = true := by decide +kernel

private theorem batch13_253 : Covers01 13 matrixRows13 253 257 :=
  of_checked01 (d := 13) (start := 253) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_253_ok

private theorem batch13_257_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 257 4 = true := by decide +kernel

private theorem batch13_257 : Covers01 13 matrixRows13 257 261 :=
  of_checked01 (d := 13) (start := 257) (n := 4) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_257_ok

private theorem batch13_261_ok :
    blockCheck01 matrixRows13 (reducedTarget 13 secondTable13) 261 3 = true := by decide +kernel

private theorem batch13_261 : Covers01 13 matrixRows13 261 264 :=
  of_checked01 (d := 13) (start := 261) (n := 3) (reducedTarget_correct 13 secondTable13 secondTable13_eq)
    (by decide) batch13_261_ok

theorem rows13_225 : Covers01 13 matrixRows13 225 264 :=
  (join01_rows (join01_rows (join01_rows batch13_225 batch13_229) (join01_rows batch13_233 (join01_rows batch13_237 batch13_241))) (join01_rows (join01_rows batch13_245 batch13_249) (join01_rows batch13_253 (join01_rows batch13_257 batch13_261))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows13_225
