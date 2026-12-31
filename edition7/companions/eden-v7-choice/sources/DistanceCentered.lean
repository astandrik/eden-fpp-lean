import DistanceLine

/-! A convenient additive form of the simultaneous band. The thresholds
are centered respectively on the two certified slopes, or on μ itself. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 1800000

theorem shell_one {n : ℕ} (hn : 0 < n) : 1 ≤ log (8*(n:ℝ)) := by
  have h1 : (1:ℝ) ≤ n := by exact_mod_cast hn
  have h := log_first (c := 7/2) (by norm_num)
  norm_num at h
  exact (show 1 ≤ log 8 by linarith only [h]).trans
    (Real.log_le_log (by norm_num) (by linarith))

theorem early_slack {m x : ℝ} {n : ℕ} (hm : 0 < m) (hm' : m ≤ 1)
    (hx : 0 < x) (hn : 0 < n) :
    m*n - 2*√(n*x) ≤ earlyTime m x n := by
  let r := radius m x n
  have hr : 0 < r := radius_pos hm hx hn
  have he : r^2/2 * (m*n) = x := radius_sq hm hx hn
  have s : r*(m*n) ≤ 2*√(n*x) := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow (2:ℝ), Real.sq_sqrt (by positivity)]
    have pos : (0:ℝ) ≤ n*x := by positivity
    linarith only [congrArg (fun t : ℝ ↦ t * (m*n)) he,
      mul_le_mul_of_nonneg_right hm' pos,pos]
  change m*n - 2*√(n*x) ≤ m*exp (-bend r)*n
  linarith only [s,mul_le_mul_of_nonneg_right (bend_lower hr) (show 0 ≤ m*n by positivity)]

theorem mean_slack {u x : ℝ} {n : ℕ} (hu : 0 < u) (hu' : u ≤ 1)
    (hx : log (8*(n:ℝ)) ≤ x) (hn : 0 < n) :
    meanRate u n * n ≤ u*n + 2*√(n*x) + 2*x := by
  have x1 := (shell_one hn).trans hx
  have xp : 0 < x := zero_lt_one.trans_le x1
  have hs := squareSlope_sq hu hn
  have a := shell_log_pos hn
  have s : squareSlope u n * (u*n) ≤ √(n*x) := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [Real.sq_sqrt (by positivity)]
    have c := mul_le_mul (mul_le_mul_of_nonneg_right hu' (Nat.cast_nonneg (α:=ℝ) n))
      hx a.le (by positivity)
    linarith only [c,congrArg (fun t : ℝ ↦ t * (u*n)) hs]
  have r : ((n%2:ℕ):ℝ) ≤ 1 :=
    ((Nat.cast_le (α:=ℝ)).mpr (show n%2 ≤ 1 by omega)).trans_eq Nat.cast_one
  rw [meanRate,add_mul,div_mul_cancel₀ _ (show (n:ℝ) ≠ 0 by positivity)]
  linarith only [hs,s,r,x1,hx]

theorem upper_slack {u d : ℝ} {n : ℕ} (hu : 0 < u) (hu' : u ≤ 1)
    (hd : 0 < d) (hd' : d ≤ 1) (hn : 0 < n) :
    upper u d n ≤ u*n + 4*√(n*lineLog d n) + 5*lineLog d n := by
  let x := lineLog d n
  let y := pointLog d n
  let v := meanRate u n
  let r := radius v y n
  let z := √(n*x)
  have hx : 0 < x := lineLog_pos hn hd hd'
  have hy : 0 < y := pointLog_pos hn hd hd'
  have hxy : y ≤ x := le_add_of_nonneg_left (shell_log_pos hn).le
  have hz : 0 ≤ z := Real.sqrt_nonneg _
  have zz : z^2 = n*x := Real.sq_sqrt (by positivity)
  have hv : 0 < v := meanRate_pos hu hn
  have he : r^2/2 * (v*n) = y := radius_sq hv hy hn
  have hM : v*n ≤ u*n + 2*z + 2*x := mean_slack hu hu' (le_add_of_nonneg_right hy.le) hn
  have hN : v*n ≤ n+2*z+2*x := by
    linarith only [hM,mul_le_mul_of_nonneg_right hu' (Nat.cast_nonneg (α:=ℝ) n)]
  have s : r*(v*n) ≤ 2*z + 2*x := by
    apply le_of_sq_le_sq _ (by positivity)
    have p := mul_le_mul hxy hN (by positivity) hx.le
    linarith only [p,zz,congrArg (fun t : ℝ ↦ t*(v*n)) he,
      mul_nonneg hz hx.le,mul_nonneg (Nat.cast_nonneg (α:=ℝ) n) hx.le]
  change v*(1+(r+r^2/2))*n ≤ u*n + 4*z + 5*x
  linarith only [s,hM,hxy,he]

/-- Same field and all positive integer distances. -/
theorem additive {m u : ℝ} (hp : 0 < m) (hl : m ≤ EdenAxis.mu)
    (hu : EdenAxis.mu ≤ u) (h1 : u ≤ 1) {δ : ℝ} (hδ : 0 < δ) :
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      let x := lineLog (min δ 1) n
      m*n - 2*√(n*x) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ u*n + 4*√(n*x) + 5*x} := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  refine (uniform hp hl hu hδ).trans (measureReal_mono ?_)
  intro w hw n hn
  have hd := lt_min hδ zero_lt_one
  have hm := hl.trans hu
  exact ⟨(early_slack hp (hm.trans h1) (lineLog_pos hn hd (min_le_right _ _)) hn).trans
    (hw n hn).1, (hw n hn).2.1,
    (hw n hn).2.2.trans (upper_slack (hp.trans_le hm) h1 hd (min_le_right _ _) hn)⟩

theorem centered {δ : ℝ} (hδ : 0 < δ) :
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      let x := lineLog (min δ 1) n
      EdenAxis.mu*n - 2*√(n*x) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ EdenAxis.mu*n + 4*√(n*x) + 5*x} :=
  additive mu_pos le_rfl le_rfl baseline.2.2 hδ


/-- A deterministic conversion to a width on the scale √(n log(8n)). -/
theorem log_cost {n : ℕ} (hn : 0 < n) {d : ℝ} (hd : 0 < d) (hd' : d ≤ 1) :
    lineLog d n ≤ (3-log d) * log (8*n) := by
  have hn' : (1:ℝ) ≤ n := by exact_mod_cast hn
  have a : 2*(n:ℝ)*(n+1) ≤ (8*n)^2 := by
    nlinarith only [hn',mul_le_mul_of_nonneg_left hn' (Nat.cast_nonneg (α:=ℝ) n)]
  have b := Real.log_le_log (by positivity) a
  rw [log_pow, Nat.cast_ofNat] at b
  have c := mul_le_mul_of_nonpos_left (shell_one hn) (Real.log_nonpos hd.le hd')
  unfold lineLog pointLog
  rw [log_div (by positivity) hd.ne']
  linarith only [b,c]

def scale (n : ℕ) : ℝ := √(n*log (8*n))

def factor (d : ℝ) : ℝ := 4*√(3-log d) + 15*(3-log d)

theorem simple_slack {n : ℕ} (hn : 0 < n) {d : ℝ} (hd : 0 < d) (hd' : d ≤ 1) :
    4*√(n*lineLog d n) + 5*lineLog d n ≤ factor d * scale n := by
  let k := 3-log d
  have hk : 0 < k := by unfold k; linarith only [Real.log_nonpos hd.le hd']
  have h := log_cost hn hd hd'
  have hl := shell_log_pos hn
  have hx := lineLog_pos hn hd hd'
  have rad : √(n*lineLog d n) ≤ √k*scale n := by
    have comp : n*lineLog d n ≤ k*(n*log (8*n)) := by
      linarith only [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α:=ℝ) n)]
    rw [scale, ← Real.sqrt_mul hk.le]
    exact Real.sqrt_le_sqrt comp
  have logs : log (8*n) ≤ 3*scale n := by
    apply le_of_sq_le_sq _ (by unfold scale; positivity)
    rw [scale,mul_pow,Real.sq_sqrt (by positivity)]
    have h8 := Real.log_le_sub_one_of_pos (show 0 < 8*(n:ℝ) by positivity)
    have h9 : log (8*n) ≤ 9*n := by linarith only [h8,Nat.cast_nonneg (α:=ℝ) n]
    linarith only [mul_le_mul_of_nonneg_right h9 hl.le]
  change _ ≤ (4*√k+15*k)*scale n
  change lineLog d n ≤ k*log (8*n) at h
  linarith only [rad,h,mul_le_mul_of_nonneg_left logs hk.le]

/-- One common random constant bounds every positive distance and both
passage times. No numerical certificate is a premise. -/
theorem centered_ae :
    ∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
      EdenAxis.mu*n - C*scale n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ EdenAxis.mu*n + C*scale n := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  let P (w : IndependentAxis.Field) :=
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
      EdenAxis.mu*n - C*scale n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ EdenAxis.mu*n + C*scale n
  change ∀ᵐ w ∂law, P w
  rw [ae_iff, ← measureReal_eq_zero_iff]
  apply le_antisymm _ measureReal_nonneg
  by_contra! hp
  let δ := law.real {w | ¬P w}/2
  have hδ : 0 < δ := by unfold δ; positivity
  let d := min δ 1
  have hd : 0 < d := lt_min hδ zero_lt_one
  have hd' : d ≤ 1 := min_le_right _ _
  have hp' : 0 < 3 - log d := by linarith only [Real.log_nonpos hd.le hd']
  let A := fun n : ℕ ↦ EdenAxis.mu*n - 2*√(n*lineLog d n)
  let B := fun n : ℕ ↦ EdenAxis.mu*n + 4*√(n*lineLog d n) + 5*lineLog d n
  let G := {w | ∀ n : ℕ, 0 < n →
    A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n}
  have hG : 1-δ ≤ law.real G := centered hδ
  have ok (w : IndependentAxis.Field) (good : w ∈ G) : P w := by
    refine ⟨factor d,by unfold factor; positivity,?_⟩
    intro n hn
    obtain ⟨lo,cmp,hi⟩ := good n hn
    have key := simple_slack hn hd hd'
    have pos := lineLog_pos hn hd hd'
    unfold A at lo
    unfold B at hi
    exact ⟨by linarith only [lo,key,pos,Real.sqrt_nonneg ((n:ℝ)*lineLog d n)],
      cmp,by linarith only [hi,key]⟩
  have sub : {w | ¬P w} ⊆ Gᶜ := fun w hw good ↦ hw (ok w good)
  have v := measureReal_mono (μ:=law) sub
  rw [probReal_compl_eq_one_sub (show MeasurableSet G from measurable_all A B)] at v
  unfold δ at hG
  linarith only [v,hG,hp]

end EdenDistance
#check EdenDistance.centered
#print axioms EdenDistance.additive
#print axioms EdenDistance.centered
#check EdenDistance.centered_ae
#print axioms EdenDistance.centered_ae
