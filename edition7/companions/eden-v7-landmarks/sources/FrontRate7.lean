import DistanceTheorem

/-! Two actual spatial frontiers on the same undirected edge field.
Membership is witnessed by a finite walk, even at a time equal to its cost.
The entrance time of (n,0) need not be monotone in n. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 32000

def axis (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {n | ∃ p : graph.Walk (0,0) ((n:ℤ),0), cost w p ≤ t}

def front (w : IndependentAxis.Field) (t : ℝ) : Set ℕ :=
  {n | ∃ y : ℤ, ∃ p : graph.Walk (0,0) ((n:ℤ),y), cost w p ≤ t}

def extent (S : ℝ → Set ℕ) (t : ℝ) : ℕ := sSup (S t)

theorem inside (w : IndependentAxis.Field) (t : ℝ) : axis w t ⊆ front w t := by
  intro n h
  exact ⟨0,h⟩

theorem origin (w : IndependentAxis.Field) {t : ℝ} (ht : 0≤t) : 0 ∈ axis w t := by
  change ∃ p : graph.Walk (0,0) (((0:ℕ):ℤ),0), cost w p ≤ t
  rw [Nat.cast_zero]
  exact ⟨SimpleGraph.Walk.nil,ht⟩

theorem price {w : IndependentAxis.Field} (hw : ∀ e, 0 < w e) {n : ℕ} {t : ℝ}
    (hn : n ∈ front w t) : line n w ≤ t := by
  obtain ⟨y,p,hp⟩ := hn
  have nonneg (j : ℤ) : 0 ≤ EdenWalk.time w ((n:ℤ),j) :=
    OAI.CompanionFPP.passageTime_nonneg (G:=graph) w (fun e ↦ (hw e).le)
      (OAI.CompanionFPP.lattice_walk (0,0) ((n:ℤ),j))
  rw [IndependentAxis.line_eq]
  rw [IndependentAxis.cost_eq] at hp
  refine le_trans (ciInf_le (f:=fun j : ℤ ↦ EdenWalk.time w ((n:ℤ),j))
    ⟨0, Set.forall_mem_range.mpr nonneg⟩ y) ?_
  exact (OAI.CompanionFPP.passageTime_le_pathCost w (fun e ↦ (hw e).le) p).trans hp

theorem inverse {S : ℝ → Set ℕ} {f g : ℕ → ℝ} {c : ℝ}
    (hc : 0 < c)
    (hf : Tendsto (fun n : ℕ ↦ f n / n) atTop (𝓝 c))
    (hg : Tendsto (fun n : ℕ ↦ g n / n) atTop (𝓝 c))
    (yes : ∀ t n, f n ≤ t → n ∈ S t)
    (bound : ∀ t n, n ∈ S t → g n ≤ t) :
    (∀ t, BddAbove (S t)) ∧
    Tendsto (fun t : ℝ ↦ (extent S t : ℝ) / t) atTop (𝓝 (1/c)) := by
  have hc2 : 0 < c/2 := by positivity
  obtain ⟨n0,hn0⟩ := eventually_atTop.1 (hg.eventually (lt_mem_nhds (show c/2<c by linarith)))
  have finite (t : ℝ) : BddAbove (S t) := by
    obtain ⟨k,hk⟩ := exists_nat_gt (t/(c/2))
    refine ⟨max n0 k,?_⟩
    intro n h
    by_contra! w
    have ab := lt_of_le_of_lt (le_max_left _ _) w
    have bc := lt_of_le_of_lt (le_max_right _ _) w
    have p : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
    have step : c/2 < g n / n := hn0 n ab.le
    have w1 := (lt_div_iff₀ p).mp step
    have w2 := (div_lt_iff₀ hc2).mp hk
    have w3 : (k:ℝ) < n := by exact_mod_cast bc
    linarith only [w1,w2,bound t n h,mul_lt_mul_of_pos_left w3 hc2]
  have going : Tendsto (extent S) atTop atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [eventually_ge_atTop (f n)] with t ht
    exact le_csSup (finite t) (yes t n ht)
  have above := (hg.comp going).inv₀ hc.ne'
  have below := (hf.comp ((tendsto_add_atTop_nat 1).comp going)).inv₀ hc.ne'
  have left := below.sub (tendsto_inv_atTop_zero (𝕜:=ℝ))
  rw [sub_zero] at left
  refine ⟨finite, ?_⟩
  rw [one_div]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' left above ?_ ?_
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
    let n := extent S t
    have too : t < f (n+1) := by
      by_contra! z
      exact (Nat.lt_succ_self n).not_ge (le_csSup (finite t) (yes _ _ z))
    have e := div_le_div_of_nonneg_left (Nat.cast_nonneg (α:=ℝ) (n+1)) ht too.le
    change (f (n+1) / ((n+1:ℕ):ℝ))⁻¹ - t⁻¹ ≤ (n:ℝ)/t
    rw [inv_div]
    rw [Nat.cast_succ] at e ⊢
    rw [add_div _ _ t,one_div] at e
    exact (sub_le_iff_le_add).mpr e
  · filter_upwards [eventually_ge_atTop (f 0), going.eventually (eventually_gt_atTop n0)] with t ht hn
    have member : extent S t ∈ S t := Nat.sSup_mem ⟨0,yes t 0 ht⟩ (finite t)
    have pp : 0 < (extent S t : ℝ) := by
      exact_mod_cast (Nat.zero_le _).trans_lt hn
    have pos : 0 < g (extent S t) := by
      have z : c/2 < g (extent S t)/(extent S t:ℝ) := hn0 _ hn.le
      exact lt_trans (mul_pos hc2 pp) ((lt_div_iff₀ pp).mp z)
    change (extent S t:ℝ)/t ≤ (g (extent S t)/(extent S t:ℝ))⁻¹
    rw [inv_div]
    exact div_le_div_of_nonneg_left pp.le pos (bound _ _ member)

theorem spatial :
    ∀ᵐ w ∂law,
    (∀ t : ℝ, 0 ≤ t →
      BddAbove (axis w t) ∧ BddAbove (front w t) ∧
      extent (axis w) t ∈ axis w t ∧ extent (front w) t ∈ front w t ∧
      extent (axis w) t ≤ extent (front w) t) ∧
    Tendsto (fun t : ℝ ↦ (extent (axis w) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) ∧
    Tendsto (fun t : ℝ ↦ (extent (front w) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) := by
  filter_upwards [IndependentAxis.positive,IndependentAxis.attained,EdenDistance.both_limits.1]
      with w hw hit limits
  have atpoint (t : ℝ) (n : ℕ) (le : passage n w ≤ t) : n ∈ axis w t := by
    obtain ⟨p,_,eq⟩ := hit n
    exact ⟨p,eq.trans_le le⟩
  have inner := inverse (S:=axis w) (f:=fun n ↦ passage n w) (g:=fun n ↦ line n w)
    EdenDistance.mu_pos limits.2 limits.1 atpoint
    (fun t _ h ↦ price hw (inside w t h))
  have outer := inverse (S:=front w) (f:=fun n ↦ passage n w) (g:=fun n ↦ line n w)
    EdenDistance.mu_pos limits.2 limits.1
    (fun t n a ↦ inside w t (atpoint t n a)) (fun _ _ h ↦ price hw h)
  refine ⟨?_,inner.2,outer.2⟩
  intro t ht
  have h : (axis w t).Nonempty := ⟨0,origin w ht⟩
  have k := Nat.sSup_mem h (inner.1 t)
  exact ⟨inner.1 t,outer.1 t,k,Nat.sSup_mem (h.mono (inside w t)) (outer.1 t),
    le_csSup (outer.1 t) (inside w t k)⟩

end V7Front
#check V7Front.spatial
#print axioms V7Front.inside
#print axioms V7Front.origin
#print axioms V7Front.price
#print axioms V7Front.inverse
#print axioms V7Front.spatial
