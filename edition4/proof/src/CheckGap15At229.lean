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


private theorem batch15_229_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 229 4 = true := by decide +kernel

private theorem batch15_229 : Covers01 15 matrixRows15 229 233 :=
  of_checked01 (d := 15) (start := 229) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_229_ok

private theorem batch15_233_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 233 4 = true := by decide +kernel

private theorem batch15_233 : Covers01 15 matrixRows15 233 237 :=
  of_checked01 (d := 15) (start := 233) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_233_ok

private theorem batch15_237_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 237 4 = true := by decide +kernel

private theorem batch15_237 : Covers01 15 matrixRows15 237 241 :=
  of_checked01 (d := 15) (start := 237) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_237_ok

private theorem batch15_241_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 241 4 = true := by decide +kernel

private theorem batch15_241 : Covers01 15 matrixRows15 241 245 :=
  of_checked01 (d := 15) (start := 241) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_241_ok

private theorem batch15_245_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 245 4 = true := by decide +kernel

private theorem batch15_245 : Covers01 15 matrixRows15 245 249 :=
  of_checked01 (d := 15) (start := 245) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_245_ok

private theorem batch15_249_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 249 4 = true := by decide +kernel

private theorem batch15_249 : Covers01 15 matrixRows15 249 253 :=
  of_checked01 (d := 15) (start := 249) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_249_ok

private theorem batch15_253_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 253 4 = true := by decide +kernel

private theorem batch15_253 : Covers01 15 matrixRows15 253 257 :=
  of_checked01 (d := 15) (start := 253) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_253_ok

private theorem batch15_257_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 257 4 = true := by decide +kernel

private theorem batch15_257 : Covers01 15 matrixRows15 257 261 :=
  of_checked01 (d := 15) (start := 257) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_257_ok

private theorem batch15_261_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 261 4 = true := by decide +kernel

private theorem batch15_261 : Covers01 15 matrixRows15 261 265 :=
  of_checked01 (d := 15) (start := 261) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_261_ok

private theorem batch15_265_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 265 4 = true := by decide +kernel

private theorem batch15_265 : Covers01 15 matrixRows15 265 269 :=
  of_checked01 (d := 15) (start := 265) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_265_ok

private theorem batch15_269_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 269 1 = true := by decide +kernel

private theorem batch15_269 : Covers01 15 matrixRows15 269 270 :=
  of_checked01 (d := 15) (start := 269) (n := 1) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_269_ok

theorem rows15_229 : Covers01 15 matrixRows15 229 270 :=
  (join01_rows (join01_rows (join01_rows batch15_229 batch15_233) (join01_rows batch15_237 (join01_rows batch15_241 batch15_245))) (join01_rows (join01_rows batch15_249 (join01_rows batch15_253 batch15_257)) (join01_rows batch15_261 (join01_rows batch15_265 batch15_269))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_229
