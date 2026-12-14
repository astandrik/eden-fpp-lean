import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_36 : pass 1 36 = true := by decide +kernel
theorem band1_37 : pass 1 37 = true := by decide +kernel
theorem band1_38 : pass 1 38 = true := by decide +kernel
theorem band1_39 : pass 1 39 = true := by decide +kernel
theorem band1_40 : pass 1 40 = true := by decide +kernel
theorem band1_41 : pass 1 41 = true := by decide +kernel
theorem band1_42 : pass 1 42 = true := by decide +kernel
theorem band1_43 : pass 1 43 = true := by decide +kernel
theorem band1_44 : pass 1 44 = true := by decide +kernel

theorem rows1_36 : Checked 1 36 45 :=
  (merge (merge (merge (single band1_36) (single band1_37)) (merge (single band1_38) (single band1_39))) (merge (merge (single band1_40) (single band1_41)) (merge (single band1_42) (merge (single band1_43) (single band1_44)))))

end EdenBands
