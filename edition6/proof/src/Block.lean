import Applied
import Reflection
import FiniteBridge
open MeasureTheory Filter Topology EdenInternal EdenCesaro EdenReflection EdenAxis

noncomputable section
namespace EdenFinal

/-- Average vertical repair cost of j² independently reflected blocks.
The directions of reflection are fair, including when a block does not drift. -/
def repair (j : ℕ) (v : Fin (j^2) → ℝ) : ℝ :=
  (∑ e, |displacement v e|) / Fintype.card (Fin (j^2) → Bool)

theorem repair_le (j : ℕ) (hj : 0 < j) (H : ℝ) (hH : 0 ≤ H)
    (v : Fin (j^2) → ℝ) (hv : ∀ i, |v i| ≤ H) : repair j v ≤ j * H := by
  apply (div_le_iff₀ (by positivity : 0 < (Fintype.card (Fin (j^2) → Bool) : ℝ))).mpr
  rw [mul_comm ((j:ℝ)*H)]
  exact absolute_bound j H hj hH v hv

/-- The outstanding comparison is about finite paths. The index u labels
possible vectors of vertical displacements BEFORE independent reflections.
The construction of this law and its coupling to the actual edge weights
are external. It makes no numerical assertion about the limit mu. -/
def FiniteBlockComparison (F : ℕ → ℝ) : Prop :=
  ∀ n j : ℕ, 0 < j → ∃ (m : ℕ) (p : Fin m → ℝ) (v : Fin m → Fin (j^2) → ℝ),
    (∀ u, 0 ≤ p u) ∧ (∑ u, p u) = 1 ∧
    (∀ u i, |v u i| ≤ (n:ℝ)*107586808) ∧
    (∫ w, point (j^2*(n+4)) w ∂law) ≤
      (j:ℝ)^2*(4+F n) + ∑ u, p u * repair j (v u)

theorem point_bound (F : ℕ → ℝ) (cmp : FiniteBlockComparison F) (n j : ℕ) (hj : 0 < j) :
    (∫ w, point (j^2*(n+4)) w ∂law) ≤
      (j:ℝ)^2*(4+F n) + ((n:ℝ)*107586808)*j := by
  obtain ⟨m,p,v,hp,hs,hv,h⟩ := cmp n j hj
  apply le_trans h
  apply add_le_add_right
  have a : ∀ u, repair j (v u) ≤ j*((n:ℝ)*107586808) :=
    fun u => repair_le j hj _ (by positivity) _ (hv u)
  have agg := Finset.sum_le_sum (s:=Finset.univ)
    (fun u _ => mul_le_mul_of_nonneg_left (a u) (hp u))
  rw [← Finset.sum_mul,hs,one_mul,mul_comm (j:ℝ)] at agg
  exact agg

theorem upper_of_blocks (F : ℕ → ℝ) (cmp : FiniteBlockComparison F)
    (L : ℝ) (convF : Tendsto (fun n : ℕ => F n/n) atTop (𝓝 L)) :
    mu ≤ L := by
  have pt (n : ℕ) : mu*(n+4) ≤ 4 + F n := by
    by_contra! contra
    let gap := mu*(n+4) - (4+F n)
    have pos : 0 < gap := sub_pos.mpr contra
    obtain ⟨k,hk⟩ := exists_nat_gt (((n:ℝ)*107586808)/gap)
    let j := k+1
    have hj : 0 < j := by simp [j]
    have hj' : 0 < (j:ℝ) := by exact_mod_cast hj
    have strict : (n:ℝ)*107586808 < j*gap :=
      (div_lt_iff₀ pos).mp (lt_trans hk (by simp [j]))
    have mul := mul_lt_mul_of_pos_left strict hj'
    have key := (mu_le_mean (j^2*(n+4))).trans (point_bound F cmp n j hj)
    push_cast at key
    unfold gap at mul
    linarith only [mul,key]
  have ht : Tendsto (fun n : ℕ => (4-4*mu)/(n:ℝ) + F n / n) atTop (𝓝 L) := by
    simpa using (tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop :
      Tendsto (fun n : ℕ => (4-4*mu)/(n:ℝ)) atTop (𝓝 0)).add convF
  apply ge_of_tendsto ht
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  have pos : 0 < (n:ℝ) := by exact_mod_cast hn
  rw [← add_div, le_div_iff₀ pos]
  linarith only [pt n]

variable {σ S : Type} [Fintype σ] [Fintype S] (N : Network σ S)
  (start : S → σ) (V : S → ℝ) (W : σ → ℝ)

theorem upper13
    (rows : ∀ i, N.base (10^9) V i + (∑ j, N.r i j * W j) ≤ N.d i * W i ∧
      N.d i * W i ≤ N.base (10^9) V i + (∑ j, N.r i j * W j) + N.a i*33)
    (extrema : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314)
    (seed : S)
    (cmp : FiniteBlockComparison (total (transition (N.P start)) (N.g start 1) seed)) :
    mu ≤ 434953314/1000000000 := by
  obtain ⟨x, _, h⟩ := policy_limit N start V W rows extrema
  have bound := (upper_of_blocks _ cmp (x seed) (h seed).1).trans (h seed).2.2
  norm_num at bound ⊢
  exact bound

end EdenFinal
end

#print axioms EdenFinal.repair_le
#print axioms EdenFinal.point_bound
#print axioms EdenFinal.upper_of_blocks
#print axioms EdenFinal.upper13
