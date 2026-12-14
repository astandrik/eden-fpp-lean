import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_81 : pass 0 81 = true := by decide +kernel
theorem band0_82 : pass 0 82 = true := by decide +kernel
theorem band0_83 : pass 0 83 = true := by decide +kernel
theorem band0_84 : pass 0 84 = true := by decide +kernel
theorem band0_85 : pass 0 85 = true := by decide +kernel

theorem rows0_81 : Checked 0 81 86 :=
  (merge (merge (single band0_81) (single band0_82)) (merge (single band0_83) (merge (single band0_84) (single band0_85))))

end EdenBands
