import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band0_66 : pass 0 66 = true := by decide +kernel
theorem band0_67 : pass 0 67 = true := by decide +kernel
theorem band0_68 : pass 0 68 = true := by decide +kernel
theorem band0_69 : pass 0 69 = true := by decide +kernel
theorem band0_70 : pass 0 70 = true := by decide +kernel

theorem rows0_66 : Checked 0 66 71 :=
  (merge (merge (single band0_66) (single band0_67)) (merge (single band0_68) (merge (single band0_69) (single band0_70))))

end EdenBands
