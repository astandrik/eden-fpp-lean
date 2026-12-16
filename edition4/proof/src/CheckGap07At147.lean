import RowJoin01
import WindowLink01
import CacheSecond07
import PriceData7

namespace EdenForty.Packed
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000


private theorem batch07_147_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 147 4 = true := by decide +kernel

private theorem batch07_147 : Covers01 7 matrixRows7 147 151 :=
  of_checked01 (d := 7) (start := 147) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_147_ok

private theorem batch07_151_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 151 4 = true := by decide +kernel

private theorem batch07_151 : Covers01 7 matrixRows7 151 155 :=
  of_checked01 (d := 7) (start := 151) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_151_ok

private theorem batch07_155_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 155 4 = true := by decide +kernel

private theorem batch07_155 : Covers01 7 matrixRows7 155 159 :=
  of_checked01 (d := 7) (start := 155) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_155_ok

private theorem batch07_159_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 159 4 = true := by decide +kernel

private theorem batch07_159 : Covers01 7 matrixRows7 159 163 :=
  of_checked01 (d := 7) (start := 159) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_159_ok

private theorem batch07_163_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 163 4 = true := by decide +kernel

private theorem batch07_163 : Covers01 7 matrixRows7 163 167 :=
  of_checked01 (d := 7) (start := 163) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_163_ok

private theorem batch07_167_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 167 4 = true := by decide +kernel

private theorem batch07_167 : Covers01 7 matrixRows7 167 171 :=
  of_checked01 (d := 7) (start := 167) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_167_ok

private theorem batch07_171_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 171 4 = true := by decide +kernel

private theorem batch07_171 : Covers01 7 matrixRows7 171 175 :=
  of_checked01 (d := 7) (start := 171) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_171_ok

private theorem batch07_175_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 175 4 = true := by decide +kernel

private theorem batch07_175 : Covers01 7 matrixRows7 175 179 :=
  of_checked01 (d := 7) (start := 175) (n := 4) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_175_ok

private theorem batch07_179_ok :
    blockCheck01 matrixRows7 (reducedTarget 7 secondTable07) 179 1 = true := by decide +kernel

private theorem batch07_179 : Covers01 7 matrixRows7 179 180 :=
  of_checked01 (d := 7) (start := 179) (n := 1) (reducedTarget_correct 7 secondTable07 secondTable07_eq)
    (by decide) batch07_179_ok

theorem rows07_147 : Covers01 7 matrixRows7 147 180 :=
  (join01_rows (join01_rows (join01_rows batch07_147 batch07_151) (join01_rows batch07_155 batch07_159)) (join01_rows (join01_rows batch07_163 batch07_167) (join01_rows batch07_171 (join01_rows batch07_175 batch07_179))))

end EdenForty.Packed
#print axioms EdenForty.Packed.rows07_147
