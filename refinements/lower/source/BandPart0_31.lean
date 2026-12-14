import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_31 : pass 0 31 = true := by decide +kernel
theorem band0_32 : pass 0 32 = true := by decide +kernel
theorem band0_33 : pass 0 33 = true := by decide +kernel
theorem band0_34 : pass 0 34 = true := by decide +kernel
theorem band0_35 : pass 0 35 = true := by decide +kernel

theorem rows0_31 : Checked 0 31 36 :=
  (merge (merge (single band0_31) (single band0_32)) (merge (single band0_33) (merge (single band0_34) (single band0_35))))

end EdenBands
