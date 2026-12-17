import LightBlock
import HourRows1
import RowJoin01
import TailTarget01
import CacheSecond01
import PriceData1

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch01_228_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 228 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_228 : Covers01 1 matrixRows1 228 235 :=
  of_checked01 (d := 1) (start := 228) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_228_ok

private theorem batch01_235_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 235 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_235 : Covers01 1 matrixRows1 235 242 :=
  of_checked01 (d := 1) (start := 235) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_235_ok

private theorem batch01_242_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 242 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_242 : Covers01 1 matrixRows1 242 249 :=
  of_checked01 (d := 1) (start := 242) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_242_ok

private theorem batch01_249_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 249 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_249 : Covers01 1 matrixRows1 249 256 :=
  of_checked01 (d := 1) (start := 249) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_249_ok

private theorem batch01_256_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 256 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_256 : Covers01 1 matrixRows1 256 263 :=
  of_checked01 (d := 1) (start := 256) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_256_ok

private theorem batch01_263_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 263 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_263 : Covers01 1 matrixRows1 263 270 :=
  of_checked01 (d := 1) (start := 263) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_263_ok

private theorem batch01_270_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 270 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_270 : Covers01 1 matrixRows1 270 277 :=
  of_checked01 (d := 1) (start := 270) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_270_ok

private theorem batch01_277_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 277 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_277 : Covers01 1 matrixRows1 277 284 :=
  of_checked01 (d := 1) (start := 277) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_277_ok

private theorem batch01_284_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 284 2 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_284 : Covers01 1 matrixRows1 284 286 :=
  of_checked01 (d := 1) (start := 284) (n := 2) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_284_ok

theorem rows01_228 : Covers01 1 matrixRows1 228 286 :=
  (join01_rows (join01_rows (join01_rows batch01_228 batch01_235) (join01_rows batch01_242 batch01_249)) (join01_rows (join01_rows batch01_256 batch01_263) (join01_rows batch01_270 (join01_rows batch01_277 batch01_284))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_228
