import EqualVectors
import CostBands
import GridBounds

/-! Composition with the oriented scalar test. No numerical assumption on any
R entry is supplied by the caller. -/
namespace EdenStencil
open EdenBaseFast LatticeNums

theorem eqVecCap_read {k a i : Nat} (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0)
    (t : Nat) : (Wide.lane (eqVecCap k a t (R (k+1))) i : Int) - 2^46 =
      EdenLowWire.equalCap (read R) k (a*stride k 0+i) t := by
  by_cases h : k = 5
  · rw [eqVecCap, if_pos h, Wide.lane_splat (by decide) hi, EdenLowWire.equalCap, if_pos h]
    decide
  · rw [eqVecCap, if_neg h, EdenLowWire.equalCap, if_neg h]
    exact groupedB_lane hk ha hi 0 t R

theorem eqVecCap_lt {k a i : Nat} (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0)
    (t : Nat) : Wide.lane (eqVecCap k a t (R (k+1))) i < 2^47 := by
  by_cases h : k = 5
  · rw [eqVecCap, if_pos h, Wide.lane_splat (by decide) hi]
    decide
  · rw [eqVecCap, if_neg h]
    exact groupedB_lt47 hk ha hi 0 t R (fun _ ↦ (R_bound (k+1) (by omega)).2)

abbrev PairRim := Nat → Nat → Nat → Nat

noncomputable def equalCheck (r : PairRim) (k a t : Nat) :=
  equalStep k t (r k a t) (r k t a) (eqVecCap k a t (R (k+1)))

def RimExact (r : PairRim) : Prop :=
  ∀ k < 6, ∀ a ≤ cut k, ∀ i < stride k 0, ∀ t,
    (Wide.lane (r k a t) i : Int) - 2^46 =
      EdenLowWire.rim (read G) (read U) k (a*stride k 0+i) t

def RimBound (r : PairRim) : Prop :=
  ∀ k < 6, ∀ a ≤ cut k, ∀ i < stride k 0, ∀ t, Wide.lane (r k a t) i < 2^47

theorem equalCheck_sound {r : PairRim} (exactR : RimExact r) (boundR : RimBound r)
    {k : Nat} (hk : k < 6) (checks : ∀ t ≤ cut k, ∀ a ≤ t, equalCheck r k a t = true) :
    EdenLowWire.Bands (read G) (read R) (read U) k := by
  intro t ht a ha i hi live
  have h := checks t ht a ha
  have hb : a ≤ cut k := Nat.le_trans ha ht
  have e := equalStep_sound hk hi live
    (fun j hj ↦ boundR k hk a hb j hj t)
    (fun j hj ↦ boundR k hk t ht j hj a)
    (fun j hj ↦ eqVecCap_lt hk hb hj t)
    h
  rw [exactR k hk a hb i hi t,exactR k hk t ht _ (flip_mid_lt hi) a,
    eqVecCap_read hk hb hi t] at e
  exact e

end EdenStencil
#print axioms EdenStencil.equalCheck_sound
