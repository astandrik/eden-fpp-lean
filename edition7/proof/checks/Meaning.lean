import DistanceCentered

/-! Checks of the interpretation, compiled without the fourteen public declarations. -/
open MeasureTheory ProbabilityTheory Filter Real IndependentAxis EdenDistance
open scoped Topology
noncomputable section
namespace RoundReview
set_option autoImplicit false
set_option maxRecDepth 22000
set_option maxHeartbeats 3500000

local instance : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)

theorem physical :
    (∀ p q : ℤ × ℤ, graph.Adj p q ↔ |p.1-q.1| + |p.2-q.2| = 1) ∧
    (law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1)) ∧
    (∀ w : Field, ∀ p : Site, cost w (.nil (u := p)) = 0) ∧
    (∀ w : Field, ∀ p q r : Site, ∀ h : graph.Adj p q, ∀ wl : graph.Walk q r,
      cost w (.cons h wl) = w ⟨s(p,q), h⟩ + cost w wl) ∧
    (∀ n : ℕ, ∀ w : Field, passage n w =
      sInf (Set.range (fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p))) ∧
    (∀ n : ℕ, ∀ w : Field, line n w =
      ⨅ j : ℤ, sInf (Set.range (fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p))) := by
  refine ⟨fun _ _ ↦ Iff.rfl, rfl, fun _ _ ↦ rfl, ?_, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
  intro w p q r h wl
  rw [cost,add_comm]
  exact congrArg (fun a ↦ a + cost w wl)
    (congrArg w (Subtype.ext Sym2.eq_swap))

def rawRatio (n : ℕ) : ℝ := (∫ w, passage n w ∂law) / (n : ℝ)

theorem inf_means :
    EdenAxis.mu = sInf (rawRatio '' {n : ℕ | 0 < n}) := by
  let S := rawRatio '' {n : ℕ | 0 < n}
  have low : ∀ x ∈ S, EdenAxis.mu ≤ x := by
    rintro _ ⟨n,hn,rfl⟩
    change 0 < n at hn
    rw [rawRatio,raw_mean,le_div_iff₀ (by exact_mod_cast hn : (0:ℝ)<n)]
    exact EdenAxis.mu_le_mean n
  have tending : Tendsto rawRatio atTop (𝓝 EdenAxis.mu) := by
    have same : EdenAxis.mu = OAI.CompanionFPP.directionalMeanConstant EdenAxis.axis :=
      OAI.CompanionFPP.timeSeminorm_embed _
    simp_rw [same,show rawRatio=(fun n : ℕ ↦ OAI.CompanionFPP.meanPassageSequence EdenAxis.axis n / (n : ℝ)) by
      funext n
      rw [rawRatio,raw_mean,EdenAxis.point_mean]]
    exact OAI.CompanionFPP.meanPassageSequence_tendsto _
  refine le_antisymm (le_csInf ⟨rawRatio 1,1,by decide,rfl⟩ low) ?_
  refine ge_of_tendsto tending ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  exact csInf_le (s:=S) ⟨_,low⟩ ⟨n,hn,rfl⟩

theorem early_formula {v x : ℝ} {n : ℕ} (hv : 0<v) (hx : 0<x) (hn : 0<n) :
    earlyTime v x n =
      n*v*exp (-√(2*x/(n*v))-x/(n*v)) := by
  have h := radius_sq hv hx hn
  have eq : radius v x n = √(2*x/(n*v)) := by
    unfold radius
    congr 1
    field_simp
  have other : x/(n*v) = radius v x n ^ 2 / 2 := by
    rw [div_eq_iff (by positivity)]
    rw [mul_comm (n:ℝ) v]
    exact h.symm
  rw [earlyTime,bend,other,← eq]
  rw [neg_add,sub_eq_add_neg]
  ring

def paperMean (u : ℝ) (n : ℕ) : ℝ :=
    (√(n*u)+√(log (8*n)))^2 + ((n%2 : ℕ) : ℝ)

theorem mean_formula {u : ℝ} {n : ℕ} (hu : 0<u) (hn : 0<n) :
    meanRate u n * n = paperMean u n := by
  have nn : (0:ℝ)<n := by exact_mod_cast hn
  have h := squareSlope_sq hu hn
  have a : √(log (8*n)) = squareSlope u n * √(n*u) := by
    have ss := squareSlope_pos hu hn
    rw [← Real.sqrt_sq (show 0 ≤ squareSlope u n * √(n*u) by positivity)]
    rw [mul_pow,Real.sq_sqrt (by positivity),mul_comm (n:ℝ) u,h]
  rw [meanRate,paperMean,a,add_mul,div_mul_cancel₀ _ nn.ne']
  have sq := Real.sq_sqrt (show 0≤(n:ℝ)*u by positivity)
  rw [show √(n*u)+squareSlope u n * √(n*u)=(1+squareSlope u n)*√(n*u) by ring,mul_pow,sq]
  ring

theorem late_formula {u y : ℝ} {n : ℕ} (hu : 0<u) (hy : 0<y) (hn : 0<n) :
    lateTime (meanRate u n) y n =
      paperMean u n + √(2*paperMean u n*y) + y := by
  have hv := meanRate_pos hu hn
  let v := meanRate u n
  let r := radius v y n
  have h : r^2/2*(v*n)=y := radius_sq hv hy hn
  have nn : (0:ℝ)<n := by exact_mod_cast hn
  have hr : 0 < r := radius_pos hv hy hn
  have hx : √(2*(v*n)*y) = r*(v*n) := by
    have vpos : 0 < v := hv
    rw [← Real.sqrt_sq (show 0 ≤ r*(v*n) by positivity)]
    rw [← h]
    congr 1
    ring
  rw [← mean_formula hu hn]
  change v * (1+(r+r^2/2))*n=v*n+√(2*(v*n)*y)+y
  rw [hx,← h]
  ring

theorem formula21 {m u δ : ℝ} (hm : 0<m) (lo : m ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ u) (hd : 0<δ) {n : ℕ} (hn : 0<n) :
    let a := rectLower m n
    let b := rectUpper u n
    let y := log (2*n*(n+1)/min δ 1)
    let x := y + log (8*n)
    rectA m δ n = n*a*exp (-√(2*x/(n*a))-x/(n*a)) ∧
    rectB u δ n = paperMean b n + √(2*paperMean b n*y) + y := by
  obtain ⟨ha,_,hb⟩ := rectRates hm lo hi n hn
  have hv := (hm.trans_le lo).trans_le hb
  have hδ : 0 < min δ 1 := lt_min hd one_pos
  have h1 := lineLog_pos hn hδ (min_le_right _ _)
  have h2 := pointLog_pos hn hδ (min_le_right _ _)
  dsimp only
  have e := early_formula ha h1 hn
  constructor
  · change earlyTime _ (lineLog (min δ 1) n) n = _
    refine e.trans ?_
    rw [lineLog,add_comm (log _)]
    rfl
  · exact late_formula hv h2 hn

end RoundReview
#check @RoundReview.physical
#check @RoundReview.inf_means
#check @RoundReview.formula21
#print axioms RoundReview.physical
#print axioms RoundReview.inf_means
#print axioms RoundReview.early_formula
#print axioms RoundReview.mean_formula
#print axioms RoundReview.late_formula
#print axioms RoundReview.formula21
