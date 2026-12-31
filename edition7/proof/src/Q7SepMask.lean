import Q7SepScale
import Q7Windows
import Q7RawCaps

/-! The two possible common donors lead to a union of rectangles. Heights use the greater of the wall and input. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

def mode (t : ℕ) := t/104%4
def offset (t : ℕ) := ((t%104/4:ℕ):ℤ)-12
def tint (t : ℕ) : Fin 4 := ⟨t%4,by omega⟩
def gate (t : ℕ) (z : ℤ) : Row := ⟨z-max (offset t) 0,mode t⟩
def pin (t : ℕ) (z : ℤ) : Pt := (z+min (offset t) 0,tint t)
def left (d m : ℕ) : Row := ⟨-(d:ℤ),m⟩
def right (n : ℕ) : Row := ⟨0,n⟩

def must (i j : Row) (selected : Bool) : Bool :=
  if i.m=3 then decide (j.h ≤ i.h-2) else
    decide ((i.m=1 ∨ i.m=2) ∧ (¬ j.owns i.h ∨
      (i.h = j.h ∧ (j.m=1 ∨ j.m=2) ∧ selected = true)))

def shared (d m n : ℕ) := d = 0 ∧ (m=1 ∨ m=2) ∧ (n=1 ∨ n=2)
def chosen (d m n : ℕ) (r : Bool) : Prop := r = true → shared d m n

def nearStrong (t : ℕ) := mode t=0 ∨ -2 ≤ offset t ∨ (mode t=3 ∧ -3 ≤ offset t)
def admiss (i : Row) (f : Bool) (t : ℕ) (z : ℤ) : Prop :=
  i.h-38 ≤ z ∧ z ≤ 53 ∧ (offset t=13 → mode t=0) ∧ i.m ≤ 3 ∧
    if f=true ∧ i.m≠3 then nearStrong t ∧ (gate t z).owns i.h
    else (f=true → i.h ≤ (gate t z).h+1) ∧ (nearStrong t ∨
       if mode t=3 then (gate t z).h ≤ i.h+1 else i.owns (gate t z).h)

theorem reconstruct (z δ : ℤ) (u : ℕ) (s : Fin 4)
    (h : -12 ≤ δ) (v : δ ≤ 13) (m : u ≤ 3) :
    ∃ t < 416, mode t = u ∧ offset t = δ ∧ tint t = s ∧
      Clip.wall z δ u = some (gate t z) ∧ Clip.atom z δ s = some (pin t z) := by
  let c : Msk := ⟨u, by omega⟩
  obtain ⟨a,b,d,e⟩ := index_fields (u := c) s h v
  have k : tint (Gain.index c δ s) = s := Fin.ext e
  refine ⟨_,a,b,d,k,?_,?_⟩
  · unfold Clip.wall gate
    rw [show mode (Gain.index c δ s) = u from b,show offset (Gain.index c δ s) = δ from d]
  · unfold Clip.atom pin
    rw [k, show offset (Gain.index c δ s) = δ from d]

theorem gate_idx {t : ℕ} (ht : t < 416) (z : ℤ) :
    key (gate t z) (pin t z).1 (pin t z).2 = t ∧ max (pin t z).1 (gate t z).h = z := by
  have h : -12 ≤ offset t ∧ offset t ≤ 13 := by unfold offset;omega
  have x : (pin t z).1-(gate t z).h = offset t := by dsimp [pin,gate]; omega
  have m : (cls (gate t z)).val = mode t := by
    have h0 : mode t < 4 := Nat.mod_lt _ (by decide)
    have h1 : (gate t z).m = mode t := rfl
    unfold cls
    split_ifs <;> norm_num <;> omega
  unfold key
  rw [x,show max (-12) (min (offset t) 13) = offset t by omega,Gain.index,m]
  dsimp only [tint,pin,gate,mode,offset]
  omega

theorem mass_pin {t : ℕ} (ht : t < 416) (z : ℤ) (u : Pt → ℤ) :
    mass (gate t z) (pin t z) u = push t z u := by
  rw [mass,(gate_idx ht z).1,(gate_idx ht z).2]

theorem strong_pin (t : ℕ) (z : ℤ) :
    Strong (gate t z) (some (pin t z)) → nearStrong t := by
  rintro (h|⟨p,e,h⟩)
  · exact Or.inl h
  have : pin t z = p := Option.some.inj e
  subst p
  unfold nearStrong
  split at h
  · rename_i eq
    change mode t = 3 at eq
    dsimp only [pin,gate] at h
    omega
  · dsimp only [pin,gate] at h
    omega

theorem side_allowed {i j : Row} {t : ℕ} {z : ℤ} (r : Bool)
    (size : i.m ≤ 3) (h : Clip.Anchored i z (offset t) (mode t))
    (s : SideOK i (some (gate t z)) (some (pin t z)))
    (rear : Rear i j (some (gate t z)))
    (need : Front i → j.owns i.h ∨ Donor i.h (some (gate t z)) (some (pin t z)))
    (give : Front i → Front j → i.h = j.h → r=true →
      Donor i.h (some (gate t z)) (some (pin t z))) :
    admiss i (must i j r) t z := by
  refine ⟨h.1,h.2.1,h.2.2.2.2.2,size,?_⟩
  split
  · next a =>
    have m := a.1
    rw [must,if_neg a.2] at m
    obtain ⟨nz,alt⟩ := of_decide_eq_true m
    have donor : Donor i.h (some (gate t z)) (some (pin t z)) := by
      rcases alt with no|⟨e,p,q⟩
      · exact (need nz).resolve_left no
      exact give nz p e q
    obtain ⟨v,eq,g,b⟩ := donor
    cases Option.some.inj eq
    exact ⟨strong_pin _ _ b,g⟩
  next a =>
    constructor
    · intro f
      have m : i.m=3 := by by_contra k; exact a ⟨f,k⟩
      rw [must,if_pos m] at f
      obtain ⟨r,e,h0⟩ := rear m (of_decide_eq_true f)
      cases Option.some.inj e
      exact h0
    exact s.2.imp_left (strong_pin t z)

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
    · exact ⟨false,by simp [chosen],side_allowed _ ok.left a ok.lSide ok.lRear ok.lNeed (fun _ _ _ _ ↦ g),
        side_allowed _ ok.right b ok.rSide ok.rRear ok.rNeed (by simp)⟩
    exact ⟨true,fun _ ↦ h,side_allowed _ ok.left a ok.lSide ok.lRear ok.lNeed (by simp),
      side_allowed _ ok.right b ok.rSide ok.rRear ok.rNeed (fun _ _ _ _ ↦ g)⟩
  refine ⟨false,by simp [chosen],side_allowed _ ok.left a ok.lSide ok.lRear ok.lNeed ?_,
    side_allowed _ ok.right b ok.rSide ok.rRear ok.rNeed (by simp)⟩
  intro x y e _
  exact (h ⟨by simpa [left,right] using e,x,y⟩).elim

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.gate_idx
#print axioms EdenQuad.GridFee.choose
