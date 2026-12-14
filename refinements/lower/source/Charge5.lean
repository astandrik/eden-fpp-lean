import Charge

/-! Every address at width 11. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_5 : bounded (count 5) (C 5) = true := by
  decide +kernel

theorem boundsH_5 : bounded (count 5) (H 5) = true := by
  decide +kernel

theorem boundsP_5 : bounded (count 5) (P 5) = true := by
  decide +kernel

theorem boundsG_5 : bounded (count 5) (G 5) = true := by
  decide +kernel

theorem boundsR_5 : bounded (count 5) (R 5) = true := by
  decide +kernel

theorem floorLo_5 : floorLo (count 5) (G 5) (C 5) = true := by
  decide +kernel

theorem floorHi_5 : floorHi (count 5) (G 5) (C 5) = true := by
  decide +kernel

theorem riseLo_5 : riseLo (count 5) (G 5) (H 5) = true := by
  decide +kernel

theorem riseHi_5 : riseHi (count 5) (G 5) (H 5) = true := by
  decide +kernel

theorem halfLo_5 : halfLo (count 5) (R 5) (P 5) = true := by
  decide +kernel

theorem halfHi_5 : halfHi (count 5) (R 5) (P 5) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_5
#print axioms LatticeNums.Cert.boundsH_5
#print axioms LatticeNums.Cert.boundsP_5
#print axioms LatticeNums.Cert.boundsG_5
#print axioms LatticeNums.Cert.boundsR_5
#print axioms LatticeNums.Cert.floorLo_5
#print axioms LatticeNums.Cert.floorHi_5
#print axioms LatticeNums.Cert.riseLo_5
#print axioms LatticeNums.Cert.riseHi_5
#print axioms LatticeNums.Cert.halfLo_5
#print axioms LatticeNums.Cert.halfHi_5
