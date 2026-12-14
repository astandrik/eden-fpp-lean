import Charge

/-! Every address at width 6. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_0 : bounded (count 0) (C 0) = true := by
  decide +kernel

theorem boundsH_0 : bounded (count 0) (H 0) = true := by
  decide +kernel

theorem boundsP_0 : bounded (count 0) (P 0) = true := by
  decide +kernel

theorem boundsG_0 : bounded (count 0) (G 0) = true := by
  decide +kernel

theorem boundsR_0 : bounded (count 0) (R 0) = true := by
  decide +kernel

theorem floorLo_0 : floorLo (count 0) (G 0) (C 0) = true := by
  decide +kernel

theorem floorHi_0 : floorHi (count 0) (G 0) (C 0) = true := by
  decide +kernel

theorem riseLo_0 : riseLo (count 0) (G 0) (H 0) = true := by
  decide +kernel

theorem riseHi_0 : riseHi (count 0) (G 0) (H 0) = true := by
  decide +kernel

theorem halfLo_0 : halfLo (count 0) (R 0) (P 0) = true := by
  decide +kernel

theorem halfHi_0 : halfHi (count 0) (R 0) (P 0) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_0
#print axioms LatticeNums.Cert.boundsH_0
#print axioms LatticeNums.Cert.boundsP_0
#print axioms LatticeNums.Cert.boundsG_0
#print axioms LatticeNums.Cert.boundsR_0
#print axioms LatticeNums.Cert.floorLo_0
#print axioms LatticeNums.Cert.floorHi_0
#print axioms LatticeNums.Cert.riseLo_0
#print axioms LatticeNums.Cert.riseHi_0
#print axioms LatticeNums.Cert.halfLo_0
#print axioms LatticeNums.Cert.halfHi_0
