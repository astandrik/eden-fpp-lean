import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_63 : pass 1 63 = true := by decide +kernel
theorem band1_64 : pass 1 64 = true := by decide +kernel
theorem band1_65 : pass 1 65 = true := by decide +kernel
theorem band1_66 : pass 1 66 = true := by decide +kernel
theorem band1_67 : pass 1 67 = true := by decide +kernel
theorem band1_68 : pass 1 68 = true := by decide +kernel
theorem band1_69 : pass 1 69 = true := by decide +kernel
theorem band1_70 : pass 1 70 = true := by decide +kernel
theorem band1_71 : pass 1 71 = true := by decide +kernel

theorem rows1_63 : Checked 1 63 72 :=
  (merge (merge (merge (single band1_63) (single band1_64)) (merge (single band1_65) (single band1_66))) (merge (merge (single band1_67) (single band1_68)) (merge (single band1_69) (merge (single band1_70) (single band1_71)))))

end EdenBands
