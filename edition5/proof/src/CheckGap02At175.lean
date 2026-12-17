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


private theorem batch02_175_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 175 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_175 : Covers01 2 matrixRows2 175 179 :=
  of_checked01 (d := 2) (start := 175) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_175_ok

private theorem batch02_179_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 179 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_179 : Covers01 2 matrixRows2 179 183 :=
  of_checked01 (d := 2) (start := 179) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_179_ok

private theorem batch02_183_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 183 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_183 : Covers01 2 matrixRows2 183 187 :=
  of_checked01 (d := 2) (start := 183) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_183_ok

private theorem batch02_187_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 187 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_187 : Covers01 2 matrixRows2 187 191 :=
  of_checked01 (d := 2) (start := 187) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_187_ok

private theorem batch02_191_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 191 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_191 : Covers01 2 matrixRows2 191 195 :=
  of_checked01 (d := 2) (start := 191) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_191_ok

private theorem batch02_195_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 195 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_195 : Covers01 2 matrixRows2 195 199 :=
  of_checked01 (d := 2) (start := 195) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_195_ok

private theorem batch02_199_ok :
    blockCheck01 matrixRows2 (reducedTarget 2 secondTable02) 199 4 = true := by
  rw [← lightBlock_eq fast_matrixRows2_eq]
  decide +kernel

private theorem batch02_199 : Covers01 2 matrixRows2 199 203 :=
  of_checked01 (d := 2) (start := 199) (n := 4) (reducedTarget_correct 2 secondTable02 secondTable02_eq)
    (by decide) batch02_199_ok

theorem rows02_175 : Covers01 2 matrixRows2 175 203 :=
  (join01_rows (join01_rows batch02_175 (join01_rows batch02_179 batch02_183)) (join01_rows (join01_rows batch02_187 batch02_191) (join01_rows batch02_195 batch02_199)))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows02_175
