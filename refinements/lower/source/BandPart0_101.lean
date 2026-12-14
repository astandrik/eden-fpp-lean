import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_101 : pass 0 101 = true := by decide +kernel
theorem band0_102 : pass 0 102 = true := by decide +kernel
theorem band0_103 : pass 0 103 = true := by decide +kernel
theorem band0_104 : pass 0 104 = true := by decide +kernel
theorem band0_105 : pass 0 105 = true := by decide +kernel

theorem rows0_101 : Checked 0 101 106 :=
  (merge (merge (single band0_101) (single band0_102)) (merge (single band0_103) (merge (single band0_104) (single band0_105))))

end EdenBands
