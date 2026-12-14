import Charge

/-! Every address at width 7. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_1 : bounded (count 1) (C 1) = true := by
  decide +kernel

theorem boundsH_1 : bounded (count 1) (H 1) = true := by
  decide +kernel

theorem boundsP_1 : bounded (count 1) (P 1) = true := by
  decide +kernel

theorem boundsG_1 : bounded (count 1) (G 1) = true := by
  decide +kernel

theorem boundsR_1 : bounded (count 1) (R 1) = true := by
  decide +kernel

theorem floorLo_1 : floorLo (count 1) (G 1) (C 1) = true := by
  decide +kernel

theorem floorHi_1 : floorHi (count 1) (G 1) (C 1) = true := by
  decide +kernel

theorem riseLo_1 : riseLo (count 1) (G 1) (H 1) = true := by
  decide +kernel

theorem riseHi_1 : riseHi (count 1) (G 1) (H 1) = true := by
  decide +kernel

theorem halfLo_1 : halfLo (count 1) (R 1) (P 1) = true := by
  decide +kernel

theorem halfHi_1 : halfHi (count 1) (R 1) (P 1) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_1
#print axioms LatticeNums.Cert.boundsH_1
#print axioms LatticeNums.Cert.boundsP_1
#print axioms LatticeNums.Cert.boundsG_1
#print axioms LatticeNums.Cert.boundsR_1
#print axioms LatticeNums.Cert.floorLo_1
#print axioms LatticeNums.Cert.floorHi_1
#print axioms LatticeNums.Cert.riseLo_1
#print axioms LatticeNums.Cert.riseHi_1
#print axioms LatticeNums.Cert.halfLo_1
#print axioms LatticeNums.Cert.halfHi_1
