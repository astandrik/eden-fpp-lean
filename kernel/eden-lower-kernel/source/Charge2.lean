import Charge

/-! Every address at width 8. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_2 : bounded (count 2) (C 2) = true := by
  decide +kernel

theorem boundsH_2 : bounded (count 2) (H 2) = true := by
  decide +kernel

theorem boundsP_2 : bounded (count 2) (P 2) = true := by
  decide +kernel

theorem boundsG_2 : bounded (count 2) (G 2) = true := by
  decide +kernel

theorem boundsR_2 : bounded (count 2) (R 2) = true := by
  decide +kernel

theorem floorLo_2 : floorLo (count 2) (G 2) (C 2) = true := by
  decide +kernel

theorem floorHi_2 : floorHi (count 2) (G 2) (C 2) = true := by
  decide +kernel

theorem riseLo_2 : riseLo (count 2) (G 2) (H 2) = true := by
  decide +kernel

theorem riseHi_2 : riseHi (count 2) (G 2) (H 2) = true := by
  decide +kernel

theorem halfLo_2 : halfLo (count 2) (R 2) (P 2) = true := by
  decide +kernel

theorem halfHi_2 : halfHi (count 2) (R 2) (P 2) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_2
#print axioms LatticeNums.Cert.boundsH_2
#print axioms LatticeNums.Cert.boundsP_2
#print axioms LatticeNums.Cert.boundsG_2
#print axioms LatticeNums.Cert.boundsR_2
#print axioms LatticeNums.Cert.floorLo_2
#print axioms LatticeNums.Cert.floorHi_2
#print axioms LatticeNums.Cert.riseLo_2
#print axioms LatticeNums.Cert.riseHi_2
#print axioms LatticeNums.Cert.halfLo_2
#print axioms LatticeNums.Cert.halfHi_2
