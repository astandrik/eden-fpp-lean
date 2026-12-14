import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_141 : pass 0 141 = true := by decide +kernel
theorem band0_142 : pass 0 142 = true := by decide +kernel
theorem band0_143 : pass 0 143 = true := by decide +kernel
theorem band0_144 : pass 0 144 = true := by decide +kernel
theorem band0_145 : pass 0 145 = true := by decide +kernel

theorem rows0_141 : Checked 0 141 146 :=
  (merge (merge (single band0_141) (single band0_142)) (merge (single band0_143) (merge (single band0_144) (single band0_145))))

end EdenBands
