import Charge

/-! Every address at width 9. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_3 : bounded (count 3) (C 3) = true := by
  decide +kernel

theorem boundsH_3 : bounded (count 3) (H 3) = true := by
  decide +kernel

theorem boundsP_3 : bounded (count 3) (P 3) = true := by
  decide +kernel

theorem boundsG_3 : bounded (count 3) (G 3) = true := by
  decide +kernel

theorem boundsR_3 : bounded (count 3) (R 3) = true := by
  decide +kernel

theorem floorLo_3 : floorLo (count 3) (G 3) (C 3) = true := by
  decide +kernel

theorem floorHi_3 : floorHi (count 3) (G 3) (C 3) = true := by
  decide +kernel

theorem riseLo_3 : riseLo (count 3) (G 3) (H 3) = true := by
  decide +kernel

theorem riseHi_3 : riseHi (count 3) (G 3) (H 3) = true := by
  decide +kernel

theorem halfLo_3 : halfLo (count 3) (R 3) (P 3) = true := by
  decide +kernel

theorem halfHi_3 : halfHi (count 3) (R 3) (P 3) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_3
#print axioms LatticeNums.Cert.boundsH_3
#print axioms LatticeNums.Cert.boundsP_3
#print axioms LatticeNums.Cert.boundsG_3
#print axioms LatticeNums.Cert.boundsR_3
#print axioms LatticeNums.Cert.floorLo_3
#print axioms LatticeNums.Cert.floorHi_3
#print axioms LatticeNums.Cert.riseLo_3
#print axioms LatticeNums.Cert.riseHi_3
#print axioms LatticeNums.Cert.halfLo_3
#print axioms LatticeNums.Cert.halfHi_3
