import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band2_12 : pass 2 12 = true := by decide +kernel
theorem band2_13 : pass 2 13 = true := by decide +kernel
theorem band2_14 : pass 2 14 = true := by decide +kernel
theorem band2_15 : pass 2 15 = true := by decide +kernel
theorem band2_16 : pass 2 16 = true := by decide +kernel
theorem band2_17 : pass 2 17 = true := by decide +kernel
theorem band2_18 : pass 2 18 = true := by decide +kernel
theorem band2_19 : pass 2 19 = true := by decide +kernel
theorem band2_20 : pass 2 20 = true := by decide +kernel
theorem band2_21 : pass 2 21 = true := by decide +kernel
theorem band2_22 : pass 2 22 = true := by decide +kernel
theorem band2_23 : pass 2 23 = true := by decide +kernel

theorem rows2_12 : Checked 2 12 24 :=
  (merge (merge (merge (single band2_12) (merge (single band2_13) (single band2_14))) (merge (single band2_15) (merge (single band2_16) (single band2_17)))) (merge (merge (single band2_18) (merge (single band2_19) (single band2_20))) (merge (single band2_21) (merge (single band2_22) (single band2_23)))))

end EdenBands
