import BandSequence

namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem band1_45 : pass 1 45 = true := by decide +kernel
theorem band1_46 : pass 1 46 = true := by decide +kernel
theorem band1_47 : pass 1 47 = true := by decide +kernel
theorem band1_48 : pass 1 48 = true := by decide +kernel
theorem band1_49 : pass 1 49 = true := by decide +kernel
theorem band1_50 : pass 1 50 = true := by decide +kernel
theorem band1_51 : pass 1 51 = true := by decide +kernel
theorem band1_52 : pass 1 52 = true := by decide +kernel
theorem band1_53 : pass 1 53 = true := by decide +kernel

theorem rows1_45 : Checked 1 45 54 :=
  (merge (merge (merge (single band1_45) (single band1_46)) (merge (single band1_47) (single band1_48))) (merge (merge (single band1_49) (single band1_50)) (merge (single band1_51) (merge (single band1_52) (single band1_53)))))

end EdenBands
