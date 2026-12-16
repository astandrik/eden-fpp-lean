import RowJoin01
import TailTarget01
import CacheSecond12
import PriceData12

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch12_261_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 261 7 = true := by decide +kernel

private theorem batch12_261 : Covers01 12 matrixRows12 261 268 :=
  of_checked01 (d := 12) (start := 261) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_261_ok

private theorem batch12_268_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 268 7 = true := by decide +kernel

private theorem batch12_268 : Covers01 12 matrixRows12 268 275 :=
  of_checked01 (d := 12) (start := 268) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_268_ok

private theorem batch12_275_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 275 7 = true := by decide +kernel

private theorem batch12_275 : Covers01 12 matrixRows12 275 282 :=
  of_checked01 (d := 12) (start := 275) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_275_ok

private theorem batch12_282_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 282 7 = true := by decide +kernel

private theorem batch12_282 : Covers01 12 matrixRows12 282 289 :=
  of_checked01 (d := 12) (start := 282) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_282_ok

private theorem batch12_289_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 289 7 = true := by decide +kernel

private theorem batch12_289 : Covers01 12 matrixRows12 289 296 :=
  of_checked01 (d := 12) (start := 289) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_289_ok

private theorem batch12_296_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 296 7 = true := by decide +kernel

private theorem batch12_296 : Covers01 12 matrixRows12 296 303 :=
  of_checked01 (d := 12) (start := 296) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_296_ok

private theorem batch12_303_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 303 7 = true := by decide +kernel

private theorem batch12_303 : Covers01 12 matrixRows12 303 310 :=
  of_checked01 (d := 12) (start := 303) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_303_ok

private theorem batch12_310_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 310 7 = true := by decide +kernel

private theorem batch12_310 : Covers01 12 matrixRows12 310 317 :=
  of_checked01 (d := 12) (start := 310) (n := 7) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_310_ok

private theorem batch12_317_ok :
    blockCheck01 matrixRows12 (tailTarget 12 secondTable12) 317 2 = true := by decide +kernel

private theorem batch12_317 : Covers01 12 matrixRows12 317 319 :=
  of_checked01 (d := 12) (start := 317) (n := 2) (tailTarget_correct 12 secondTable12 secondTable12_eq)
    (by decide) batch12_317_ok

theorem rows12_261 : Covers01 12 matrixRows12 261 319 :=
  (join01_rows (join01_rows (join01_rows batch12_261 batch12_268) (join01_rows batch12_275 batch12_282)) (join01_rows (join01_rows batch12_289 batch12_296) (join01_rows batch12_303 (join01_rows batch12_310 batch12_317))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows12_261
