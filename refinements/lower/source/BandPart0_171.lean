import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_171 : pass 0 171 = true := by decide +kernel
theorem band0_172 : pass 0 172 = true := by decide +kernel
theorem band0_173 : pass 0 173 = true := by decide +kernel
theorem band0_174 : pass 0 174 = true := by decide +kernel
theorem band0_175 : pass 0 175 = true := by decide +kernel

theorem rows0_171 : Checked 0 171 176 :=
  (merge (merge (single band0_171) (single band0_172)) (merge (single band0_173) (merge (single band0_174) (single band0_175))))

end EdenBands
