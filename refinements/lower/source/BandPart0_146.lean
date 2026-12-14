import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_146 : pass 0 146 = true := by decide +kernel
theorem band0_147 : pass 0 147 = true := by decide +kernel
theorem band0_148 : pass 0 148 = true := by decide +kernel
theorem band0_149 : pass 0 149 = true := by decide +kernel
theorem band0_150 : pass 0 150 = true := by decide +kernel

theorem rows0_146 : Checked 0 146 151 :=
  (merge (merge (single band0_146) (single band0_147)) (merge (single band0_148) (merge (single band0_149) (single band0_150))))

end EdenBands
