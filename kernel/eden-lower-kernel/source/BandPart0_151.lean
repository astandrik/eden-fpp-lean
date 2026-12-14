import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_151 : pass 0 151 = true := by decide +kernel
theorem band0_152 : pass 0 152 = true := by decide +kernel
theorem band0_153 : pass 0 153 = true := by decide +kernel
theorem band0_154 : pass 0 154 = true := by decide +kernel
theorem band0_155 : pass 0 155 = true := by decide +kernel

theorem rows0_151 : Checked 0 151 156 :=
  (merge (merge (single band0_151) (single band0_152)) (merge (single band0_153) (merge (single band0_154) (single band0_155))))

end EdenBands
