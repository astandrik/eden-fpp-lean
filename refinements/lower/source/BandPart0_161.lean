import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_161 : pass 0 161 = true := by decide +kernel
theorem band0_162 : pass 0 162 = true := by decide +kernel
theorem band0_163 : pass 0 163 = true := by decide +kernel
theorem band0_164 : pass 0 164 = true := by decide +kernel
theorem band0_165 : pass 0 165 = true := by decide +kernel

theorem rows0_161 : Checked 0 161 166 :=
  (merge (merge (single band0_161) (single band0_162)) (merge (single band0_163) (merge (single band0_164) (single band0_165))))

end EdenBands
