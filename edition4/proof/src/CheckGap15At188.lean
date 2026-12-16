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


private theorem batch15_188_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 188 4 = true := by decide +kernel

private theorem batch15_188 : Covers01 15 matrixRows15 188 192 :=
  of_checked01 (d := 15) (start := 188) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_188_ok

private theorem batch15_192_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 192 4 = true := by decide +kernel

private theorem batch15_192 : Covers01 15 matrixRows15 192 196 :=
  of_checked01 (d := 15) (start := 192) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_192_ok

private theorem batch15_196_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 196 4 = true := by decide +kernel

private theorem batch15_196 : Covers01 15 matrixRows15 196 200 :=
  of_checked01 (d := 15) (start := 196) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_196_ok

private theorem batch15_200_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 200 4 = true := by decide +kernel

private theorem batch15_200 : Covers01 15 matrixRows15 200 204 :=
  of_checked01 (d := 15) (start := 200) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_200_ok

private theorem batch15_204_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 204 4 = true := by decide +kernel

private theorem batch15_204 : Covers01 15 matrixRows15 204 208 :=
  of_checked01 (d := 15) (start := 204) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_204_ok

private theorem batch15_208_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 208 4 = true := by decide +kernel

private theorem batch15_208 : Covers01 15 matrixRows15 208 212 :=
  of_checked01 (d := 15) (start := 208) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_208_ok

private theorem batch15_212_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 212 4 = true := by decide +kernel

private theorem batch15_212 : Covers01 15 matrixRows15 212 216 :=
  of_checked01 (d := 15) (start := 212) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_212_ok

private theorem batch15_216_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 216 4 = true := by decide +kernel

private theorem batch15_216 : Covers01 15 matrixRows15 216 220 :=
  of_checked01 (d := 15) (start := 216) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_216_ok

private theorem batch15_220_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 220 4 = true := by decide +kernel

private theorem batch15_220 : Covers01 15 matrixRows15 220 224 :=
  of_checked01 (d := 15) (start := 220) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_220_ok

private theorem batch15_224_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 224 4 = true := by decide +kernel

private theorem batch15_224 : Covers01 15 matrixRows15 224 228 :=
  of_checked01 (d := 15) (start := 224) (n := 4) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_224_ok

private theorem batch15_228_ok :
    blockCheck01 matrixRows15 (reducedTarget 15 secondTable15) 228 1 = true := by decide +kernel

private theorem batch15_228 : Covers01 15 matrixRows15 228 229 :=
  of_checked01 (d := 15) (start := 228) (n := 1) (reducedTarget_correct 15 secondTable15 secondTable15_eq)
    (by decide) batch15_228_ok

theorem rows15_188 : Covers01 15 matrixRows15 188 229 :=
  (join01_rows (join01_rows (join01_rows batch15_188 batch15_192) (join01_rows batch15_196 (join01_rows batch15_200 batch15_204))) (join01_rows (join01_rows batch15_208 (join01_rows batch15_212 batch15_216)) (join01_rows batch15_220 (join01_rows batch15_224 batch15_228))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows15_188
