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


private theorem batch11_184_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 184 4 = true := by decide +kernel

private theorem batch11_184 : Covers01 11 matrixRows11 184 188 :=
  of_checked01 (d := 11) (start := 184) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_184_ok

private theorem batch11_188_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 188 4 = true := by decide +kernel

private theorem batch11_188 : Covers01 11 matrixRows11 188 192 :=
  of_checked01 (d := 11) (start := 188) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_188_ok

private theorem batch11_192_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 192 4 = true := by decide +kernel

private theorem batch11_192 : Covers01 11 matrixRows11 192 196 :=
  of_checked01 (d := 11) (start := 192) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_192_ok

private theorem batch11_196_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 196 4 = true := by decide +kernel

private theorem batch11_196 : Covers01 11 matrixRows11 196 200 :=
  of_checked01 (d := 11) (start := 196) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_196_ok

private theorem batch11_200_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 200 4 = true := by decide +kernel

private theorem batch11_200 : Covers01 11 matrixRows11 200 204 :=
  of_checked01 (d := 11) (start := 200) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_200_ok

private theorem batch11_204_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 204 4 = true := by decide +kernel

private theorem batch11_204 : Covers01 11 matrixRows11 204 208 :=
  of_checked01 (d := 11) (start := 204) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_204_ok

private theorem batch11_208_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 208 4 = true := by decide +kernel

private theorem batch11_208 : Covers01 11 matrixRows11 208 212 :=
  of_checked01 (d := 11) (start := 208) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_208_ok

private theorem batch11_212_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 212 4 = true := by decide +kernel

private theorem batch11_212 : Covers01 11 matrixRows11 212 216 :=
  of_checked01 (d := 11) (start := 212) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_212_ok

private theorem batch11_216_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 216 4 = true := by decide +kernel

private theorem batch11_216 : Covers01 11 matrixRows11 216 220 :=
  of_checked01 (d := 11) (start := 216) (n := 4) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_216_ok

private theorem batch11_220_ok :
    blockCheck01 matrixRows11 (reducedTarget 11 secondTable11) 220 1 = true := by decide +kernel

private theorem batch11_220 : Covers01 11 matrixRows11 220 221 :=
  of_checked01 (d := 11) (start := 220) (n := 1) (reducedTarget_correct 11 secondTable11 secondTable11_eq)
    (by decide) batch11_220_ok

theorem rows11_184 : Covers01 11 matrixRows11 184 221 :=
  (join01_rows (join01_rows (join01_rows batch11_184 batch11_188) (join01_rows batch11_192 (join01_rows batch11_196 batch11_200))) (join01_rows (join01_rows batch11_204 batch11_208) (join01_rows batch11_212 (join01_rows batch11_216 batch11_220))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows11_184
