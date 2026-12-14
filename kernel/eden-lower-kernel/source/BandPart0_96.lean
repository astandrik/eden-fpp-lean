import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_96 : pass 0 96 = true := by decide +kernel
theorem band0_97 : pass 0 97 = true := by decide +kernel
theorem band0_98 : pass 0 98 = true := by decide +kernel
theorem band0_99 : pass 0 99 = true := by decide +kernel
theorem band0_100 : pass 0 100 = true := by decide +kernel

theorem rows0_96 : Checked 0 96 101 :=
  (merge (merge (single band0_96) (single band0_97)) (merge (single band0_98) (merge (single band0_99) (single band0_100))))

end EdenBands
