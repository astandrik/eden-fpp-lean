import RowJoin01
import TailTarget01
import CacheSecond09
import PriceData9

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch09_252_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 252 7 = true := by decide +kernel

private theorem batch09_252 : Covers01 9 matrixRows9 252 259 :=
  of_checked01 (d := 9) (start := 252) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_252_ok

private theorem batch09_259_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 259 7 = true := by decide +kernel

private theorem batch09_259 : Covers01 9 matrixRows9 259 266 :=
  of_checked01 (d := 9) (start := 259) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_259_ok

private theorem batch09_266_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 266 7 = true := by decide +kernel

private theorem batch09_266 : Covers01 9 matrixRows9 266 273 :=
  of_checked01 (d := 9) (start := 266) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_266_ok

private theorem batch09_273_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 273 7 = true := by decide +kernel

private theorem batch09_273 : Covers01 9 matrixRows9 273 280 :=
  of_checked01 (d := 9) (start := 273) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_273_ok

private theorem batch09_280_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 280 7 = true := by decide +kernel

private theorem batch09_280 : Covers01 9 matrixRows9 280 287 :=
  of_checked01 (d := 9) (start := 280) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_280_ok

private theorem batch09_287_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 287 7 = true := by decide +kernel

private theorem batch09_287 : Covers01 9 matrixRows9 287 294 :=
  of_checked01 (d := 9) (start := 287) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_287_ok

private theorem batch09_294_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 294 7 = true := by decide +kernel

private theorem batch09_294 : Covers01 9 matrixRows9 294 301 :=
  of_checked01 (d := 9) (start := 294) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_294_ok

private theorem batch09_301_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 301 7 = true := by decide +kernel

private theorem batch09_301 : Covers01 9 matrixRows9 301 308 :=
  of_checked01 (d := 9) (start := 301) (n := 7) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_301_ok

private theorem batch09_308_ok :
    blockCheck01 matrixRows9 (tailTarget 9 secondTable09) 308 2 = true := by decide +kernel

private theorem batch09_308 : Covers01 9 matrixRows9 308 310 :=
  of_checked01 (d := 9) (start := 308) (n := 2) (tailTarget_correct 9 secondTable09 secondTable09_eq)
    (by decide) batch09_308_ok

theorem rows09_252 : Covers01 9 matrixRows9 252 310 :=
  (join01_rows (join01_rows (join01_rows batch09_252 batch09_259) (join01_rows batch09_266 batch09_273)) (join01_rows (join01_rows batch09_280 batch09_287) (join01_rows batch09_294 (join01_rows batch09_301 batch09_308))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows09_252
