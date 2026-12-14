import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_116 : pass 0 116 = true := by decide +kernel
theorem band0_117 : pass 0 117 = true := by decide +kernel
theorem band0_118 : pass 0 118 = true := by decide +kernel
theorem band0_119 : pass 0 119 = true := by decide +kernel
theorem band0_120 : pass 0 120 = true := by decide +kernel

theorem rows0_116 : Checked 0 116 121 :=
  (merge (merge (single band0_116) (single band0_117)) (merge (single band0_118) (merge (single band0_119) (single band0_120))))

end EdenBands
