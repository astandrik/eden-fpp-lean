import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_41 : pass 0 41 = true := by decide +kernel
theorem band0_42 : pass 0 42 = true := by decide +kernel
theorem band0_43 : pass 0 43 = true := by decide +kernel
theorem band0_44 : pass 0 44 = true := by decide +kernel
theorem band0_45 : pass 0 45 = true := by decide +kernel

theorem rows0_41 : Checked 0 41 46 :=
  (merge (merge (single band0_41) (single band0_42)) (merge (single band0_43) (merge (single band0_44) (single band0_45))))

end EdenBands
