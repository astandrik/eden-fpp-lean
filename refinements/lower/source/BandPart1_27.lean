import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_27 : pass 1 27 = true := by decide +kernel
theorem band1_28 : pass 1 28 = true := by decide +kernel
theorem band1_29 : pass 1 29 = true := by decide +kernel
theorem band1_30 : pass 1 30 = true := by decide +kernel
theorem band1_31 : pass 1 31 = true := by decide +kernel
theorem band1_32 : pass 1 32 = true := by decide +kernel
theorem band1_33 : pass 1 33 = true := by decide +kernel
theorem band1_34 : pass 1 34 = true := by decide +kernel
theorem band1_35 : pass 1 35 = true := by decide +kernel

theorem rows1_27 : Checked 1 27 36 :=
  (merge (merge (merge (single band1_27) (single band1_28)) (merge (single band1_29) (single band1_30))) (merge (merge (single band1_31) (single band1_32)) (merge (single band1_33) (merge (single band1_34) (single band1_35)))))

end EdenBands
