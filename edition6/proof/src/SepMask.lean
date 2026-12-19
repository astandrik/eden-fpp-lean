import SepScale
import SepPrice
import TriRawCaps

/-! The two possible common donors lead to a union of rectangles. Heights use the greater of the wall and input. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def mode (t : ℕ) := t/104%3
def offset (t : ℕ) := ((t%104/4:ℕ):ℤ)-12
def tint (t : ℕ) : Fin 4 := ⟨t%4,by omega⟩
def gate (t : ℕ) (z : ℤ) : Row := ⟨z-max (offset t) 0,mode t⟩
def pin (t : ℕ) (z : ℤ) : Pt := (z+min (offset t) 0,tint t)
def left (d m : ℕ) : Row := ⟨-(d:ℤ),m⟩
def right (n : ℕ) : Row := ⟨0,n⟩

def must (i j : Row) (selected : Bool) : Bool :=
  decide (i.m ≠ 0 ∧ (¬ j.owns i.h ∨ (i.h = j.h ∧ j.m ≠ 0 ∧ selected = true)))

def shared (d m n : ℕ) := d = 0 ∧ m ≠ 0 ∧ n ≠ 0
def chosen (d m n : ℕ) (r : Bool) : Prop := r = true → shared d m n

def admiss (i : Row) (f : Bool) (t : ℕ) (z : ℤ) : Prop :=
  i.h-38 ≤ z ∧ z ≤ 53 ∧ (offset t=13 → mode t=0) ∧
    if f then (mode t=0 ∨ -2 ≤ offset t) ∧ (gate t z).owns i.h
    else mode t=0 ∨ -2 ≤ offset t ∨ i.owns (gate t z).h

theorem reconstruct (z δ : ℤ) (u : ℕ) (s : Fin 4)
    (h : -12 ≤ δ) (v : δ ≤ 13) (m : u ≤ 2) :
    ∃ t < 312, mode t = u ∧ offset t = δ ∧ tint t = s ∧
      Clip.wall z δ u = some (gate t z) ∧ Clip.atom z δ s = some (pin t z) := by
  let c : Msk := ⟨u, by omega⟩
  obtain ⟨a,b,d,e⟩ := index_fields (u := c) s h v
  have k : tint (Gain.index c δ s) = s := Fin.ext e
  refine ⟨_,a,b,d,k,?_,?_⟩
  · unfold Clip.wall gate
    rw [show mode (Gain.index c δ s) = u from b,show offset (Gain.index c δ s) = δ from d]
  · unfold Clip.atom pin
    rw [k, show offset (Gain.index c δ s) = δ from d]

theorem gate_idx {t : ℕ} (ht : t < 312) (z : ℤ) :
    key (gate t z) (pin t z).1 (pin t z).2 = t ∧ max (pin t z).1 (gate t z).h = z := by
  have h : -12 ≤ offset t ∧ offset t ≤ 13 := by unfold offset;omega
  have x : (pin t z).1-(gate t z).h = offset t := by dsimp [pin,gate]; omega
  have m : (cls (gate t z)).val = mode t := by
    dsimp [cls,gate]
    split
    · next h => exact h.symm
    · split
      · next h => exact h.symm
      · have l : mode t < 3 := Nat.mod_lt _ (by decide)
        change 2 = mode t
        omega
  unfold key
  rw [x,show max (-12) (min (offset t) 13) = offset t by omega,Gain.index,m]
  dsimp only [tint,pin,gate,mode,offset]
  omega

theorem mass_pin {t : ℕ} (ht : t < 312) (z : ℤ) (u : Pt → ℤ) :
    mass (gate t z) (pin t z) u = push t z u := by
  rw [mass,(gate_idx ht z).1,(gate_idx ht z).2]

theorem strong_pin (t : ℕ) (z : ℤ) :
    Strong (gate t z) (some (pin t z)) → mode t=0 ∨ -2 ≤ offset t := by
  rintro (h|⟨p,e,h⟩)
  · exact Or.inl h
  have : pin t z = p := Option.some.inj e
  subst p
  right
  dsimp [pin,gate] at h
  omega

theorem side_allowed {i j : Row} {t : ℕ} {z : ℤ} (r : Bool)
    (h : Clip.Anchored i z (offset t) (mode t))
    (s : SideOK i (some (gate t z)) (some (pin t z)))
    (need : i.m ≠ 0 → j.owns i.h ∨ Donor i.h (some (gate t z)) (some (pin t z)))
    (give : i.m ≠ 0 → j.m ≠ 0 → i.h = j.h → r=true →
      Donor i.h (some (gate t z)) (some (pin t z))) :
    admiss i (must i j r) t z := by
  refine ⟨h.1,h.2.1,h.2.2.2.2.2,?_⟩
  split
  · next a =>
    obtain ⟨nz,alt⟩ := of_decide_eq_true a
    have donor : Donor i.h (some (gate t z)) (some (pin t z)) := by
      rcases alt with no|⟨e,p,q⟩
      · exact (need nz).resolve_left no
      exact give nz p e q
    obtain ⟨v,eq,g,b⟩ := donor
    cases Option.some.inj eq
    exact ⟨strong_pin _ _ b,g⟩
  rcases s.2 with g|g
  · exact (strong_pin _ _ g).imp_right Or.inl
  · exact Or.inr (Or.inr g)

theorem choose {d m n t u : ℕ} {z w : ℤ}
    (a : Clip.Anchored (left d m) z (offset t) (mode t))
    (b : Clip.Anchored (right n) w (offset u) (mode u))
    (ok : PairOK (left d m) (right n) (some (gate t z)) (some (gate u w))
      (some (pin t z)) (some (pin u w))) :
    ∃ r : Bool, chosen d m n r ∧
      admiss (left d m) (must (left d m) (right n) (!r)) t z ∧
      admiss (right n) (must (right n) (left d m) r) u w := by
  by_cases h : shared d m n
  · have e : (left d m).h = (right n).h := by simp [left,right,h.1]
    rcases ok.common h.2.1 h.2.2 e with g|g
    · exact ⟨false,by simp [chosen],side_allowed _ a ok.lSide ok.lNeed (fun _ _ _ _ ↦ g),
        side_allowed _ b ok.rSide ok.rNeed (by simp)⟩
    exact ⟨true,fun _ ↦ h,side_allowed _ a ok.lSide ok.lNeed (by simp),
      side_allowed _ b ok.rSide ok.rNeed (fun _ _ _ _ ↦ g)⟩
  refine ⟨false,by simp [chosen],side_allowed _ a ok.lSide ok.lNeed ?_,
    side_allowed _ b ok.rSide ok.rNeed (by simp)⟩
  intro x y e _
  exact (h ⟨by simpa [left,right] using e,x,y⟩).elim

end EdenTri.GridFee
#print axioms EdenTri.GridFee.gate_idx
#print axioms EdenTri.GridFee.choose
