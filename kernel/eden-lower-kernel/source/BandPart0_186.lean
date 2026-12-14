import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_186 : pass 0 186 = true := by decide +kernel
theorem band0_187 : pass 0 187 = true := by decide +kernel
theorem band0_188 : pass 0 188 = true := by decide +kernel
theorem band0_189 : pass 0 189 = true := by decide +kernel
theorem band0_190 : pass 0 190 = true := by decide +kernel

theorem rows0_186 : Checked 0 186 191 :=
  (merge (merge (single band0_186) (single band0_187)) (merge (single band0_188) (merge (single band0_189) (single band0_190))))

end EdenBands
