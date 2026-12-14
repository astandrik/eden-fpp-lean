import Charge

/-! Every address at width 10. Each kernel reduction is independent.
Disable async elaboration to keep the large temporaries of separate checks disjoint. -/
namespace LatticeNums.Cert
open Wide.Affine EdenBaseFast

set_option Elab.async false
set_option maxHeartbeats 6000000

theorem boundsC_4 : bounded (count 4) (C 4) = true := by
  decide +kernel

theorem boundsH_4 : bounded (count 4) (H 4) = true := by
  decide +kernel

theorem boundsP_4 : bounded (count 4) (P 4) = true := by
  decide +kernel

theorem boundsG_4 : bounded (count 4) (G 4) = true := by
  decide +kernel

theorem boundsR_4 : bounded (count 4) (R 4) = true := by
  decide +kernel

theorem floorLo_4 : floorLo (count 4) (G 4) (C 4) = true := by
  decide +kernel

theorem floorHi_4 : floorHi (count 4) (G 4) (C 4) = true := by
  decide +kernel

theorem riseLo_4 : riseLo (count 4) (G 4) (H 4) = true := by
  decide +kernel

theorem riseHi_4 : riseHi (count 4) (G 4) (H 4) = true := by
  decide +kernel

theorem halfLo_4 : halfLo (count 4) (R 4) (P 4) = true := by
  decide +kernel

theorem halfHi_4 : halfHi (count 4) (R 4) (P 4) = true := by
  decide +kernel

end LatticeNums.Cert

#print axioms LatticeNums.Cert.boundsC_4
#print axioms LatticeNums.Cert.boundsH_4
#print axioms LatticeNums.Cert.boundsP_4
#print axioms LatticeNums.Cert.boundsG_4
#print axioms LatticeNums.Cert.boundsR_4
#print axioms LatticeNums.Cert.floorLo_4
#print axioms LatticeNums.Cert.floorHi_4
#print axioms LatticeNums.Cert.riseLo_4
#print axioms LatticeNums.Cert.riseHi_4
#print axioms LatticeNums.Cert.halfLo_4
#print axioms LatticeNums.Cert.halfHi_4
