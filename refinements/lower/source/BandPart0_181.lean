import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_181 : pass 0 181 = true := by decide +kernel
theorem band0_182 : pass 0 182 = true := by decide +kernel
theorem band0_183 : pass 0 183 = true := by decide +kernel
theorem band0_184 : pass 0 184 = true := by decide +kernel
theorem band0_185 : pass 0 185 = true := by decide +kernel

theorem rows0_181 : Checked 0 181 186 :=
  (merge (merge (single band0_181) (single band0_182)) (merge (single band0_183) (merge (single band0_184) (single band0_185))))

end EdenBands
