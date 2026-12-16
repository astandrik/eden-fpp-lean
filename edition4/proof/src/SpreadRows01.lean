import SpreadDigits01
import SpreadBlock01
import CertifiedRows01

/-! Componentwise interval comparison after aligning the maximal central height. -/
namespace EdenPrice
open EdenForty.Packed
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 3000000

def zeroTriple01 : Triple := ⟨0,0,0⟩

def spreadRows01 : List Triple → List Triple → List Triple → Bool
  | a :: as', c :: cs, r :: rs =>
      goodTriple01 a && goodTriple01 c && goodTriple01 r && inTriple01 a c r &&
      spreadRows01 as' cs rs
  | [], [], [] => true
  | _, _, _ => false

def spreadInput01 (d D : ℕ) (p : List Triple) : List Triple :=
  List.replicate (3*(D-d)) zeroTriple01 ++ p

def alignedCheck01 (d D : ℕ) (p C R : List Triple) : Bool :=
  spreadRows01 (spreadInput01 d D p) C R

theorem zero_limb01 : ∀ t : Fin 133, limb 133 59 t.val 0 = 0 := by decide +kernel

theorem represented_pad01 (d D : ℕ) (p : List Triple) (i j : ℕ) (hj : j < 399) :
    represented01 (spreadInput01 d D p) i j = padZ01 d D (represented01 p) i j := by
  unfold spreadInput01 padZ01
  by_cases h : i < 3*(D-d)
  · rw [if_pos h]
    unfold represented01 select01
    rw [List.getElem?_append_left (by simpa using h), List.getElem?_replicate_of_lt h]
    change rowCell01 zeroTriple01 j = 0
    have hz : zeroTriple01.atC (j%3) = 0 := by
      unfold Triple.atC zeroTriple01
      split <;> rfl
    rw [rowCell01, hz]
    exact zero_limb01 ⟨j/3,by omega⟩
  rw [if_neg h]
  unfold represented01 select01
  rw [List.getElem?_append_right (by simpa using le_of_not_gt h), List.length_replicate]

theorem spreadRows_le01 (a c r : List Triple) (h : spreadRows01 a c r = true)
    (i : ℕ) (hi : i < a.length) (j : ℕ) (hj : j < 399) :
    |2*represented01 a i j - represented01 c i j| ≤ represented01 r i j := by
  induction a generalizing c r i with
  | nil => simp at hi
  | cons x xs ih =>
    cases c with
    | nil => simp [spreadRows01] at h
    | cons y ys =>
      cases r with
      | nil => simp [spreadRows01] at h
      | cons z zs =>
        rw [spreadRows01] at h
        simp only [Bool.and_eq_true] at h
        obtain ⟨⟨⟨⟨hx,hy⟩,hz⟩,hxyz⟩,rest⟩ := h
        cases i with
        | zero => exact inTriple01_sound x y z hx hy hz hxyz j hj
        | succ k =>
          have u := ih ys zs rest k (by simpa using hi)
          simpa only [represented01, select01, List.getElem?_cons_succ] using u

theorem inSpread_of_aligned01 (d D : ℕ) (hd : d ≤ D) (p C R : List Triple)
    (length : p.length = 3*(133+d)) (h : alignedCheck01 d D p C R = true) :
    InSpread01 d D (represented01 p) (represented01 C) (represented01 R) := by
  intro i hi j hj
  have hl : (spreadInput01 d D p).length = 3*(133+D) := by
    simp only [spreadInput01, List.length_append, List.length_replicate, length]
    omega
  have b := spreadRows_le01 _ _ _ h i (by rw [hl]; exact hi) j hj
  rwa [represented_pad01 d D p i j hj] at b

end EdenPrice
#print axioms EdenPrice.inSpread_of_aligned01
