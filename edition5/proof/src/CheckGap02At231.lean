import LightBlock
import HourRows2
import RowJoin01
import TailTarget01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_231_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 231 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_231 : Covers01 2 matrixRows2 231 238 :=
  of_checked01 (d := 2) (start := 231) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_231_ok

private theorem batch02_238_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 238 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_238 : Covers01 2 matrixRows2 238 245 :=
  of_checked01 (d := 2) (start := 238) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_238_ok

private theorem batch02_245_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 245 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_245 : Covers01 2 matrixRows2 245 252 :=
  of_checked01 (d := 2) (start := 245) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_245_ok

private theorem batch02_252_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 252 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_252 : Covers01 2 matrixRows2 252 259 :=
  of_checked01 (d := 2) (start := 252) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_252_ok

private theorem batch02_259_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 259 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_259 : Covers01 2 matrixRows2 259 266 :=
  of_checked01 (d := 2) (start := 259) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_259_ok

private theorem batch02_266_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 266 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_266 : Covers01 2 matrixRows2 266 273 :=
  of_checked01 (d := 2) (start := 266) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_266_ok

private theorem batch02_273_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 273 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_273 : Covers01 2 matrixRows2 273 280 :=
  of_checked01 (d := 2) (start := 273) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_273_ok

private theorem batch02_280_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 280 7 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_280 : Covers01 2 matrixRows2 280 287 :=
  of_checked01 (d := 2) (start := 280) (n := 7) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_280_ok

private theorem batch02_287_ok :
    blockCheck01 matrixRows2 (tailTarget 2 secondTable02) 287 2 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_287 : Covers01 2 matrixRows2 287 289 :=
  of_checked01 (d := 2) (start := 287) (n := 2) (tailTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_287_ok

theorem rows02_231 : Covers01 2 matrixRows2 231 289 :=
  (join01_rows (join01_rows (join01_rows batch02_231 batch02_238) (join01_rows batch02_245 batch02_252)) (join01_rows (join01_rows batch02_259 batch02_266) (join01_rows batch02_273 (join01_rows batch02_280 batch02_287))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_231
