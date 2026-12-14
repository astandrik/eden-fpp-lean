import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band2_24 : pass 2 24 = true := by decide +kernel
theorem band2_25 : pass 2 25 = true := by decide +kernel
theorem band2_26 : pass 2 26 = true := by decide +kernel
theorem band2_27 : pass 2 27 = true := by decide +kernel
theorem band2_28 : pass 2 28 = true := by decide +kernel
theorem band2_29 : pass 2 29 = true := by decide +kernel
theorem band2_30 : pass 2 30 = true := by decide +kernel
theorem band2_31 : pass 2 31 = true := by decide +kernel
theorem band2_32 : pass 2 32 = true := by decide +kernel
theorem band2_33 : pass 2 33 = true := by decide +kernel
theorem band2_34 : pass 2 34 = true := by decide +kernel
theorem band2_35 : pass 2 35 = true := by decide +kernel

theorem rows2_24 : Checked 2 24 36 :=
  (merge (merge (merge (single band2_24) (merge (single band2_25) (single band2_26))) (merge (single band2_27) (merge (single band2_28) (single band2_29)))) (merge (merge (single band2_30) (merge (single band2_31) (single band2_32))) (merge (single band2_33) (merge (single band2_34) (single band2_35)))))

end EdenBands
