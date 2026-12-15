import TiltRows
import TiltSound
import CapLink

namespace EdenMoment
open EdenUpper
open WideGeo (rate move adv target arrival)
open EdenCap (price Active mem_active UniqueTargets unique_active)
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192
noncomputable section

def value (w m : ℕ) : ℝ := 1 + (14 / 1000 : ℝ) * ((price w m : ℝ) / 1000000000)
def keep (s t g m : ℕ) : Bool := adv g || price t (move g m) ≤ price s m
def selected (s len : ℕ) (g d : ℕ → ℕ) (m : ℕ) :=
  (Active len g).filter (fun j ↦ keep s (d j) (g j) m)
def diff (s t g m : ℕ) : ℝ :=
  value s m - value t (move g m) / (if adv g then (31441037 / 31250000 : ℝ) else 1)

theorem one_term (s t g m : ℕ) :
    (14 / 1000000000000 : ℝ) *
       ((loCost s t g m : ℝ) - 31250000 / 31441037 * (hiCost t g m : ℝ)) ≤
    if keep s t g m then (rate g m : ℝ) * diff s t g m else 0 := by
  by_cases a : adv g
  · have hk : keep s t g m = true := by simp [keep,a]
    rw [if_pos hk,loCost,hiCost,low,high,if_pos a,if_pos a,diff,if_pos a,value,value]
    push_cast
    have pos : 0 ≤ (rate g m : ℝ) := by positivity
    linarith only [pos]
  · by_cases c : price t (move g m) ≤ price s m
    · have hk : keep s t g m = true := by simp [keep,a,c]
      rw [if_pos hk,loCost,hiCost,low,high,if_neg a,if_neg a,diff,if_neg a,
        value,value,Nat.cast_mul,Nat.cast_sub c]
      push_cast
      exact le_of_eq (by ring)
    · have hk : keep s t g m = false := by simp [keep,a,c]
      simp [hk,loCost,hiCost,low,high,a,Nat.sub_eq_zero_of_le (le_of_not_ge c)]

theorem price_gain (s len : ℕ) (g d : ℕ → ℕ) (m : ℕ)
    (zero : ∀ j < len, target (g j) = 0 → rate (g j) m = 0)
    (ok : Paid s len g d m) :
    (14/1000 : ℝ) * value s m ≤
      ∑ j ∈ selected s len g d m, (rate (g j) m : ℝ) * diff s (d j) (g j) m := by
  rw [selected,Finset.sum_filter]
  have drop :
      ∑ j ∈ Active len g, (if keep s (d j) (g j) m then
          (rate (g j) m : ℝ) * diff s (d j) (g j) m else 0) =
        ∑ j ∈ Finset.range len, (if keep s (d j) (g j) m then
          (rate (g j) m : ℝ) * diff s (d j) (g j) m else 0) := by
    apply Finset.sum_filter_of_ne
    intro j hj ne he
    exact ne (by simp [zero _ (Finset.mem_range.mp hj) he])
  rw [drop]
  refine le_trans ?_ (Finset.sum_le_sum (fun j _ ↦ one_term s (d j) (g j) m))
  have cast (f : Nat → Nat) (k : Nat) : ((∑ j ∈ Finset.range k, f j : Nat):ℝ) =
      ∑ j ∈ Finset.range k, (f j : ℝ) := by
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, Nat.cast_add, ih]
  have cost : ((31250000000 * hiSum len g d m +
      31441037 * (1000000000000 + 14 * price s m) : ℕ):ℝ) ≤
      ((31441037000 * loSum s len g d m : ℕ):ℝ) := Nat.cast_le.mpr ok
  unfold hiSum loSum at cost
  simp only [Nat.cast_add,Nat.cast_ofNat,Nat.cast_mul,cast] at cost
  rw [← Finset.mul_sum,Finset.sum_sub_distrib,← Finset.mul_sum]
  unfold value
  linarith only [cost]

theorem of_groups {σ γ : Type} (η ρ : ℝ) (sites : σ → Finset Label)
    (U : σ → ℝ) (i : σ) (s : Finset γ) (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool)
    (addr : γ → Address)
    (gain : η * U i ≤ ∑ j ∈ s, (r j : ℝ) * (U i - U (dest j) / (if adv j then ρ else 1)))
    (targets : Function.Injective (fun j : ↥s ↦ addr j.val))
    (slots : ∀ j ∈ s, ∃ f : Fin (r j) → Slot, Function.Injective f ∧
      (∀ e, (f e).site ∈ sites i) ∧ (∀ e, (f e).target = addr j) ∧
      (∀ e, Supplied (sites i) (sites (dest j)) (if adv j then 1 else 0) (f e))) :
    Row η ρ sites U i := by
  classical
  choose a inj src eq ok using fun j : ↥s ↦ slots j.val j.property
  let E := Σ j : ↥s, Fin (r j.val)
  have no_dup : Function.Injective (fun z : E ↦ a z.1 z.2) := by
    rintro ⟨j,e⟩ ⟨k,d⟩ h
    change a j e = a k d at h
    have he : j = k := targets ((eq j e).symm.trans ((congrArg Slot.target h).trans (eq k d)))
    subst k
    rw [inj j h]
  let e := (Fintype.equivFin E).symm
  let val (j : γ) : ℝ := U i - U (dest j) / (if adv j then ρ else 1)
  refine ⟨Fintype.card E,fun t ↦ a (e t).1 (e t).2,fun t ↦ dest (e t).1.val,
    fun t ↦ adv (e t).1.val,?_,fun _ ↦ src _ _,no_dup.comp e.injective,fun _ ↦ ok _ _⟩
  have h : η * U i ≤ ∑ t, val (e t).1.val := by
    rw [e.sum_comp (fun z : E ↦ val z.1.val), Fintype.sum_sigma]
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    exact gain.trans (Finset.sum_finset_coe (fun j ↦ (r j:ℝ)*val j) s).symm.le
  unfold val at h
  rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at h
  linarith only [h]

end
end EdenMoment
#print axioms EdenMoment.one_term
#print axioms EdenMoment.price_gain
#print axioms EdenMoment.of_groups
