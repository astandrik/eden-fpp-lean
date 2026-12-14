import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_176 : pass 0 176 = true := by decide +kernel
theorem band0_177 : pass 0 177 = true := by decide +kernel
theorem band0_178 : pass 0 178 = true := by decide +kernel
theorem band0_179 : pass 0 179 = true := by decide +kernel
theorem band0_180 : pass 0 180 = true := by decide +kernel

theorem rows0_176 : Checked 0 176 181 :=
  (merge (merge (single band0_176) (single band0_177)) (merge (single band0_178) (merge (single band0_179) (single band0_180))))

end EdenBands
