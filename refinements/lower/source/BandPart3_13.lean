import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band3_13 : pass 3 13 = true := by decide +kernel
theorem band3_14 : pass 3 14 = true := by decide +kernel
theorem band3_15 : pass 3 15 = true := by decide +kernel
theorem band3_16 : pass 3 16 = true := by decide +kernel
theorem band3_17 : pass 3 17 = true := by decide +kernel
theorem band3_18 : pass 3 18 = true := by decide +kernel
theorem band3_19 : pass 3 19 = true := by decide +kernel
theorem band3_20 : pass 3 20 = true := by decide +kernel
theorem band3_21 : pass 3 21 = true := by decide +kernel
theorem band3_22 : pass 3 22 = true := by decide +kernel
theorem band3_23 : pass 3 23 = true := by decide +kernel
theorem band3_24 : pass 3 24 = true := by decide +kernel

theorem rows3_13 : Checked 3 13 25 :=
  (merge (merge (merge (single band3_13) (merge (single band3_14) (single band3_15))) (merge (single band3_16) (merge (single band3_17) (single band3_18)))) (merge (merge (single band3_19) (merge (single band3_20) (single band3_21))) (merge (single band3_22) (merge (single band3_23) (single band3_24)))))

end EdenBands
