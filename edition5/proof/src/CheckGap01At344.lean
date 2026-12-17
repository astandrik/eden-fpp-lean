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


private theorem batch01_344_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 344 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_344 : Covers01 1 matrixRows1 344 351 :=
  of_checked01 (d := 1) (start := 344) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_344_ok

private theorem batch01_351_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 351 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_351 : Covers01 1 matrixRows1 351 358 :=
  of_checked01 (d := 1) (start := 351) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_351_ok

private theorem batch01_358_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 358 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_358 : Covers01 1 matrixRows1 358 365 :=
  of_checked01 (d := 1) (start := 358) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_358_ok

private theorem batch01_365_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 365 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_365 : Covers01 1 matrixRows1 365 372 :=
  of_checked01 (d := 1) (start := 365) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_365_ok

private theorem batch01_372_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 372 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_372 : Covers01 1 matrixRows1 372 379 :=
  of_checked01 (d := 1) (start := 372) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_372_ok

private theorem batch01_379_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 379 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_379 : Covers01 1 matrixRows1 379 386 :=
  of_checked01 (d := 1) (start := 379) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_379_ok

private theorem batch01_386_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 386 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_386 : Covers01 1 matrixRows1 386 393 :=
  of_checked01 (d := 1) (start := 386) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_386_ok

private theorem batch01_393_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 393 7 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_393 : Covers01 1 matrixRows1 393 400 :=
  of_checked01 (d := 1) (start := 393) (n := 7) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_393_ok

private theorem batch01_400_ok :
    blockCheck01 matrixRows1 (tailTarget 1 secondTable01) 400 2 = true := by
  rw [← lightBlock_eq fast_matrixRows1_eq]
  decide +kernel

private theorem batch01_400 : Covers01 1 matrixRows1 400 402 :=
  of_checked01 (d := 1) (start := 400) (n := 2) (tailTarget_correct 1 secondTable01 secondTable01_eq)
    (by decide) batch01_400_ok

theorem rows01_344 : Covers01 1 matrixRows1 344 402 :=
  (join01_rows (join01_rows (join01_rows batch01_344 batch01_351) (join01_rows batch01_358 batch01_365)) (join01_rows (join01_rows batch01_372 batch01_379) (join01_rows batch01_386 (join01_rows batch01_393 batch01_400))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows01_344
