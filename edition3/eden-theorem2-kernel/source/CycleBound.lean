import LineExp
import TiltRows
import CapRows

/-! No ordering assumption on the interior transitions. At a fixed column choose a
counterexample of least price. Each successor with lower price is already controlled.
For the others, monotonicity of the static cost under enlarging the source set suffices. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis EdenUpper
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

lemma price_contra {m : ℕ} (u g c η : ℝ) (U G : Fin m → ℝ)
    (hu : 0 < u) (bad : u < g) (hc : 0 ≤ c) (strict : 0 < c + η*u)
    (pos : ∀ i, 0 < U i) (step : c + ∑ i, U i ≤ ((m:ℝ) - η) * u)
    (bell : ((m:ℝ)-η) * g ≤ c + ∑ i, G i)
    (down : ∀ i, G i ≤ g) (smaller : ∀ i, U i < u → G i ≤ U i) : False := by
  have gp := hu.trans bad
  have drops : ∑ i, U i < ∑ _ : Fin m, u := by
    rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    linarith only [strict, step]
  obtain ⟨j,hj,hlt⟩ := Finset.exists_lt_of_sum_lt drops
  have small (i : Fin m) (h : U i < u) : u*G i < g*U i :=
    (mul_le_mul_of_nonneg_left (smaller i h) hu.le).trans_lt
      (mul_lt_mul_of_pos_right bad (pos i))
  have all (i : Fin m) : u*G i ≤ g*U i := by
    rcases lt_or_ge (U i) u with h|h
    · exact (small i h).le
    · exact (mul_le_mul_of_nonneg_left (down i) hu.le).trans
        ((mul_comm u g).le.trans (mul_le_mul_of_nonneg_left h gp.le))
  have less : ∑ i, u*G i < ∑ i, g*U i := Finset.sum_lt_sum
    (fun i _ ↦ all i) ⟨j,hj,small j hlt⟩
  rw [← Finset.mul_sum, ← Finset.mul_sum] at less
  linarith only [less, mul_le_mul_of_nonneg_left step gp.le,
    mul_le_mul_of_nonneg_left bell hu.le, mul_le_mul_of_nonneg_right bad.le hc]

variable {σ : Type} {sites : σ → Finset Label}

def advance (b : Bool) (k : ℕ) := if b then k else k+1

def Pays (sites : σ → Finset Label) (η c : ℝ) (V : ℕ → σ → ℝ) : Prop :=
  ∀ (k : ℕ) (i : σ),
  ∃ (m : ℕ) (a : Fin m → Slot) (dest : Fin m → σ) (adv : Fin m → Bool),
    (c + ∑ e, V (advance (adv e) k) (dest e) ≤ ((m:ℝ) - η) * V (k+1) i) ∧
    (∀ e, (a e).site ∈ sites i) ∧ Function.Injective a ∧
    (∀ e, Supplied (sites i) (sites (dest e)) (if adv e then 1 else 0) (a e))

/-- The state type only records the support labels. The actual representative sites
in the plane are chosen from the current set on each invocation. -/
theorem controlled [Finite σ] {η c : ℝ} {G : Set Vertex → ℝ} {V : ℕ → σ → ℝ}
    (target : ℤ)
    (hg : inequality G η c) (mono : shrinking G)
    (hc : 0 ≤ c) (strict : ∀ u, 0 < u → 0 < c + η*u)
    (positive : ∀ k i, 0 < V k i) (pays : Pays sites η c V)
    (terminal : ∀ i B f, Holds (sites i) target B f → G B ≤ V 0 i)
    (k : ℕ) (i : σ) (B : Set Vertex) (f : Frame)
    (h : Holds (sites i) (target-k) B f) :
    G B ≤ V k i := by
  classical
  induction k generalizing i B f with
  | zero =>
    rw [Nat.cast_zero,sub_zero] at h
    exact terminal i B f h
  | succ k ih =>
    let x := target - ((k+1:ℕ):ℤ)
    let failures := {j : σ | ∃ D r, Holds (sites j) x D r ∧ V (k+1) j < G D}
    by_contra! hbad
    have ne : failures.Nonempty := ⟨i,B,f,h,hbad⟩
    obtain ⟨j,hj,lo⟩ := Set.exists_min_image failures (V (k+1)) (Set.toFinite _) ne
    obtain ⟨D,r,held,bad⟩ := hj
    obtain ⟨m,a,dest,adv,cost,src,inj,ok⟩ := pays k j
    have reps (e : Fin m) : ∃ v ∈ D, located x r (addr (a e).site) v := held _ (src e)
    choose v hv loc using reps
    let move (e : Fin m) := (a e).lift r (v e)
    let C (e : Fin m) := insert (move e).dst D
    have bell := hg m D move C hv (Slot.lift_injective inj loc)
      (fun _ ↦ insert_nonempty _ _) (fun _ ↦ Set.Subset.rfl)
    apply price_contra (V (k+1) j) (G D) c η
      (fun e ↦ V (advance (adv e) k) (dest e)) (fun e ↦ G (C e))
      (positive _ _) bad hc (strict _ (positive _ _)) (fun _ ↦ positive _ _)
      cost bell (fun e ↦ mono ⟨_,hv e⟩ (Set.subset_insert ..))
    intro e smaller
    obtain ⟨r',h'⟩ := held.transfer (a := a e) (loc e) (ok e)
    change Holds _ _ (C e) r' at h'
    cases hmove : adv e with
    | true =>
      rw [hmove, if_pos rfl, show x+1=target-(k:ℤ) by unfold x; omega] at h'
      exact ih (dest e) (C e) r' h'
    | false =>
      rw [hmove,if_neg (by decide : false ≠ true),add_zero] at h'
      rw [hmove] at smaller
      by_contra! hgt
      exact not_lt.mpr (lo (dest e) ⟨C e,r',h',hgt⟩) smaller

#print axioms EdenT2.controlled

end EdenT2
end

