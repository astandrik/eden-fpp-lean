import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_136 : pass 0 136 = true := by decide +kernel
theorem band0_137 : pass 0 137 = true := by decide +kernel
theorem band0_138 : pass 0 138 = true := by decide +kernel
theorem band0_139 : pass 0 139 = true := by decide +kernel
theorem band0_140 : pass 0 140 = true := by decide +kernel

theorem rows0_136 : Checked 0 136 141 :=
  (merge (merge (single band0_136) (single band0_137)) (merge (single band0_138) (merge (single band0_139) (single band0_140))))

end EdenBands
