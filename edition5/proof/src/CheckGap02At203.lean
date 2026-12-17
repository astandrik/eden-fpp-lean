import LightBlock
import HourRows2
import RowJoin01
import WindowLink01
import CacheSecond02
import PriceData2

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch02_203_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 203 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_203 : Covers01 2 matrixRows2 203 207 :=
  of_checked01 (d := 2) (start := 203) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_203_ok

private theorem batch02_207_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 207 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_207 : Covers01 2 matrixRows2 207 211 :=
  of_checked01 (d := 2) (start := 207) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_207_ok

private theorem batch02_211_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 211 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_211 : Covers01 2 matrixRows2 211 215 :=
  of_checked01 (d := 2) (start := 211) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_211_ok

private theorem batch02_215_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 215 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_215 : Covers01 2 matrixRows2 215 219 :=
  of_checked01 (d := 2) (start := 215) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_215_ok

private theorem batch02_219_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 219 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_219 : Covers01 2 matrixRows2 219 223 :=
  of_checked01 (d := 2) (start := 219) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_219_ok

private theorem batch02_223_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 223 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_223 : Covers01 2 matrixRows2 223 227 :=
  of_checked01 (d := 2) (start := 223) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_223_ok

private theorem batch02_227_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 227 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_227 : Covers01 2 matrixRows2 227 231 :=
  of_checked01 (d := 2) (start := 227) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_227_ok

theorem rows02_203 : Covers01 2 matrixRows2 203 231 :=
  (join01_rows (join01_rows batch02_203 (join01_rows batch02_207 batch02_211)) (join01_rows (join01_rows batch02_215 batch02_219) (join01_rows batch02_223 batch02_227)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_203
