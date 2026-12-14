import BandSequence
import Band5_0

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band5_1 : pass 5 1 = true := by decide +kernel
theorem band5_2 : pass 5 2 = true := by decide +kernel
theorem band5_3 : pass 5 3 = true := by decide +kernel
theorem band5_4 : pass 5 4 = true := by decide +kernel
theorem band5_5 : pass 5 5 = true := by decide +kernel
theorem band5_6 : pass 5 6 = true := by decide +kernel
theorem band5_7 : pass 5 7 = true := by decide +kernel
theorem band5_8 : pass 5 8 = true := by decide +kernel
theorem band5_9 : pass 5 9 = true := by decide +kernel
theorem band5_10 : pass 5 10 = true := by decide +kernel
theorem band5_11 : pass 5 11 = true := by decide +kernel
theorem band5_12 : pass 5 12 = true := by decide +kernel
theorem band5_13 : pass 5 13 = true := by decide +kernel
theorem band5_14 : pass 5 14 = true := by decide +kernel
theorem band5_15 : pass 5 15 = true := by decide +kernel

theorem rows5_0 : Checked 5 0 16 :=
  (merge (merge (merge (merge (single band5_0) (single band5_1)) (merge (single band5_2) (single band5_3))) (merge (merge (single band5_4) (single band5_5)) (merge (single band5_6) (single band5_7)))) (merge (merge (merge (single band5_8) (single band5_9)) (merge (single band5_10) (single band5_11))) (merge (merge (single band5_12) (single band5_13)) (merge (single band5_14) (single band5_15)))))

end EdenBands
