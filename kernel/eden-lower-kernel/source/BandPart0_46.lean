import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_46 : pass 0 46 = true := by decide +kernel
theorem band0_47 : pass 0 47 = true := by decide +kernel
theorem band0_48 : pass 0 48 = true := by decide +kernel
theorem band0_49 : pass 0 49 = true := by decide +kernel
theorem band0_50 : pass 0 50 = true := by decide +kernel

theorem rows0_46 : Checked 0 46 51 :=
  (merge (merge (single band0_46) (single band0_47)) (merge (single band0_48) (merge (single band0_49) (single band0_50))))

end EdenBands
