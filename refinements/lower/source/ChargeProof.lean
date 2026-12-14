import Charge0
import Charge1
import Charge2
import Charge3
import Charge4
import Charge5
import WideRoundProof

/-! Unconditional equalities on all six levels, including the padding addresses. -/
namespace LatticeNums
open Wide.Affine EdenBaseFast

namespace Cert

theorem boundsCAll {k : Nat} (hk : k < 6) : bounded (count k) (C k) = true := by
  match k with
  | 0 => exact boundsC_0
  | 1 => exact boundsC_1
  | 2 => exact boundsC_2
  | 3 => exact boundsC_3
  | 4 => exact boundsC_4
  | 5 => exact boundsC_5
  | _+6 => omega

theorem boundsHAll {k : Nat} (hk : k < 6) : bounded (count k) (H k) = true := by
  match k with
  | 0 => exact boundsH_0
  | 1 => exact boundsH_1
  | 2 => exact boundsH_2
  | 3 => exact boundsH_3
  | 4 => exact boundsH_4
  | 5 => exact boundsH_5
  | _+6 => omega

theorem boundsPAll {k : Nat} (hk : k < 6) : bounded (count k) (P k) = true := by
  match k with
  | 0 => exact boundsP_0
  | 1 => exact boundsP_1
  | 2 => exact boundsP_2
  | 3 => exact boundsP_3
  | 4 => exact boundsP_4
  | 5 => exact boundsP_5
  | _+6 => omega

theorem boundsGAll {k : Nat} (hk : k < 6) : bounded (count k) (G k) = true := by
  match k with
  | 0 => exact boundsG_0
  | 1 => exact boundsG_1
  | 2 => exact boundsG_2
  | 3 => exact boundsG_3
  | 4 => exact boundsG_4
  | 5 => exact boundsG_5
  | _+6 => omega

theorem boundsRAll {k : Nat} (hk : k < 6) : bounded (count k) (R k) = true := by
  match k with
  | 0 => exact boundsR_0
  | 1 => exact boundsR_1
  | 2 => exact boundsR_2
  | 3 => exact boundsR_3
  | 4 => exact boundsR_4
  | 5 => exact boundsR_5
  | _+6 => omega

theorem floorLoAll {k : Nat} (hk : k < 6) : floorLo (count k) (G k) (C k) = true := by
  match k with
  | 0 => exact floorLo_0
  | 1 => exact floorLo_1
  | 2 => exact floorLo_2
  | 3 => exact floorLo_3
  | 4 => exact floorLo_4
  | 5 => exact floorLo_5
  | _+6 => omega

theorem floorHiAll {k : Nat} (hk : k < 6) : floorHi (count k) (G k) (C k) = true := by
  match k with
  | 0 => exact floorHi_0
  | 1 => exact floorHi_1
  | 2 => exact floorHi_2
  | 3 => exact floorHi_3
  | 4 => exact floorHi_4
  | 5 => exact floorHi_5
  | _+6 => omega

theorem riseLoAll {k : Nat} (hk : k < 6) : riseLo (count k) (G k) (H k) = true := by
  match k with
  | 0 => exact riseLo_0
  | 1 => exact riseLo_1
  | 2 => exact riseLo_2
  | 3 => exact riseLo_3
  | 4 => exact riseLo_4
  | 5 => exact riseLo_5
  | _+6 => omega

theorem riseHiAll {k : Nat} (hk : k < 6) : riseHi (count k) (G k) (H k) = true := by
  match k with
  | 0 => exact riseHi_0
  | 1 => exact riseHi_1
  | 2 => exact riseHi_2
  | 3 => exact riseHi_3
  | 4 => exact riseHi_4
  | 5 => exact riseHi_5
  | _+6 => omega

theorem halfLoAll {k : Nat} (hk : k < 6) : halfLo (count k) (R k) (P k) = true := by
  match k with
  | 0 => exact halfLo_0
  | 1 => exact halfLo_1
  | 2 => exact halfLo_2
  | 3 => exact halfLo_3
  | 4 => exact halfLo_4
  | 5 => exact halfLo_5
  | _+6 => omega

theorem halfHiAll {k : Nat} (hk : k < 6) : halfHi (count k) (R k) (P k) = true := by
  match k with
  | 0 => exact halfHi_0
  | 1 => exact halfHi_1
  | 2 => exact halfHi_2
  | 3 => exact halfHi_3
  | 4 => exact halfHi_4
  | 5 => exact halfHi_5
  | _+6 => omega

end Cert

theorem bounded_C {k : Nat} (hk : k < 6) : bounded (count k) (C k) = true :=
  Cert.boundsCAll hk

theorem lane_C {k i : Nat} (hk : k < 6) (hi : i < count k) : Wide.lane (C k) i < 2^47 :=
  (bounded_iff _ _).mp (bounded_C hk) i hi

theorem bounded_H {k : Nat} (hk : k < 6) : bounded (count k) (H k) = true :=
  Cert.boundsHAll hk

theorem lane_H {k i : Nat} (hk : k < 6) (hi : i < count k) : Wide.lane (H k) i < 2^47 :=
  (bounded_iff _ _).mp (bounded_H hk) i hi

theorem bounded_P {k : Nat} (hk : k < 6) : bounded (count k) (P k) = true :=
  Cert.boundsPAll hk

theorem lane_P {k i : Nat} (hk : k < 6) (hi : i < count k) : Wide.lane (P k) i < 2^47 :=
  (bounded_iff _ _).mp (bounded_P hk) i hi

theorem read_C {k i : Nat} (hk : k < 6) (hi : i < count k) :
    read C k i = 13728492 * read G k i / 10000000 :=
  floor_eq (Cert.boundsGAll hk) (bounded_C hk) (Cert.floorLoAll hk) (Cert.floorHiAll hk) hi

theorem read_H {k i : Nat} (hk : k < 6) (hi : i < count k) :
    read H k i = (100 * read G k i + 58) / 59 :=
  rise_eq (Cert.boundsGAll hk) (bounded_H hk) (Cert.riseLoAll hk) (Cert.riseHiAll hk) hi

theorem read_P {k i : Nat} (hk : k < 6) (hi : i < count k) :
    read P k i = (read R k i + 1) / 2 :=
  half_eq (Cert.boundsRAll hk) (bounded_P hk) (Cert.halfLoAll hk) (Cert.halfHiAll hk) hi

end LatticeNums
