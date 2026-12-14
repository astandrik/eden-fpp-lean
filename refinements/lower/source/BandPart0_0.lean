import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_0 : pass 0 0 = true := by decide +kernel
theorem band0_1 : pass 0 1 = true := by decide +kernel
theorem band0_2 : pass 0 2 = true := by decide +kernel
theorem band0_3 : pass 0 3 = true := by decide +kernel
theorem band0_4 : pass 0 4 = true := by decide +kernel
theorem band0_5 : pass 0 5 = true := by decide +kernel
theorem band0_6 : pass 0 6 = true := by decide +kernel
theorem band0_7 : pass 0 7 = true := by decide +kernel
theorem band0_8 : pass 0 8 = true := by decide +kernel
theorem band0_9 : pass 0 9 = true := by decide +kernel
theorem band0_10 : pass 0 10 = true := by decide +kernel
theorem band0_11 : pass 0 11 = true := by decide +kernel
theorem band0_12 : pass 0 12 = true := by decide +kernel
theorem band0_13 : pass 0 13 = true := by decide +kernel

theorem rows0_0 : Checked 0 0 14 :=
  (merge (merge (merge (single band0_0) (merge (single band0_1) (single band0_2))) (merge (merge (single band0_3) (single band0_4)) (merge (single band0_5) (single band0_6)))) (merge (merge (single band0_7) (merge (single band0_8) (single band0_9))) (merge (merge (single band0_10) (single band0_11)) (merge (single band0_12) (single band0_13)))))

end EdenBands
