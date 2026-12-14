import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_191 : pass 0 191 = true := by decide +kernel
theorem band0_192 : pass 0 192 = true := by decide +kernel
theorem band0_193 : pass 0 193 = true := by decide +kernel
theorem band0_194 : pass 0 194 = true := by decide +kernel
theorem band0_195 : pass 0 195 = true := by decide +kernel

theorem rows0_191 : Checked 0 191 196 :=
  (merge (merge (single band0_191) (single band0_192)) (merge (single band0_193) (merge (single band0_194) (single band0_195))))

end EdenBands
