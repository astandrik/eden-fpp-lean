import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Probability.Distributions.Exponential
import Mathlib.Tactic.Convert
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Measurability
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.SimpRw

/-!
Scalar entropy estimate for the exponential point bound.
The proof fixes u = exp(-ra) and varies r. This is equivalent to the
cutoff derivative argument in the text, but only needs one derivative.
-/
open Set Filter Topology
noncomputable section
namespace EdenGamma

def mix (u r : ℝ) : ℝ := 1-u+u*r

def gap (u r : ℝ) : ℝ :=
  mix u r * Real.log (mix u r) - u*r*Real.log r +
  (1-r+Real.log r)*u*Real.log u

def change (u r : ℝ) : ℝ :=
  u * (Real.log (mix u r/r) + (1/r-1)*Real.log u)

theorem mix_pos {u r : ℝ} (hu : 0 < u) (hu' : u ≤ 1) (hr : 0 < r) :
    0 < mix u r :=
  add_pos_of_nonneg_of_pos (sub_nonneg.mpr hu') (mul_pos hu hr)

theorem change_down {u r : ℝ} (hu : 0 < u) (hu' : u ≤ 1)
    (hr : 0 < r) (hr' : r ≤ 1) : change u r ≤ 0 := by
  have v := Real.log_le_sub_one_of_pos (div_pos (mix_pos hu hu' hr) hr)
  have w := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos hu)
    (sub_nonneg.mpr ((le_div_iff₀ hr).mpr (show 1*r ≤ 1 by simpa)))
  have eq : mix u r/r - 1 + (1/r-1)*(u-1) = 0 := by
    unfold mix
    field_simp
    ring
  exact mul_nonpos_of_nonneg_of_nonpos hu.le (by linarith only [v,w,eq])

theorem change_up {u r : ℝ} (hu : 0 < u) (hr : 1 ≤ r) :
    0 ≤ change u r := by
  have pos : 0 < r := by linarith
  have h : 0 ≤ 1-1/r := sub_nonneg.mpr ((div_le_iff₀ pos).mpr (by simpa))
  have g := strictConcaveOn_log_Ioi.concaveOn.2
    (show u ∈ Ioi (0:ℝ) from hu) (show (1:ℝ) ∈ Ioi 0 by simp)
    h (by positivity : 0 ≤ (1:ℝ)/r) (by ring)
  have eq : (1-1/r)*u+1/r*1=mix u r/r := by
    unfold mix
    field_simp
    ring
  simp only [smul_eq_mul] at g
  rw [eq,Real.log_one] at g
  exact mul_nonneg hu.le (by linarith only [g])

theorem gap_deriv {u r : ℝ} (hu : 0 < u) (hu' : u ≤ 1) (hr : 0 < r) :
    HasDerivAt (gap u) (change u r) r := by
  have hm := mix_pos hu hu' hr
  have d : HasDerivAt (mix u) u r := by
    unfold mix
    simpa only [mul_one] using (((hasDerivAt_id' r).const_mul u).const_add (1-u))
  have a := d.mul (d.log hm.ne')
  have b := ((hasDerivAt_id' r).const_mul u).mul (Real.hasDerivAt_log hr.ne')
  have c := ((((hasDerivAt_id' r).const_sub 1).add
    (Real.hasDerivAt_log hr.ne')).mul_const u).mul_const (Real.log u)
  unfold gap
  convert! (a.sub b).add c using 1
  unfold change
  rw [Real.log_div hm.ne' hr.ne']
  field_simp
  ring

theorem gap_nonneg {u r : ℝ} (hu : 0 < u) (hu' : u ≤ 1) (hr : 0 < r) :
    0 ≤ gap u r := by
  have start : gap u 1 = 0 := by simp [gap,mix]
  have der (x : ℝ) (hx : 0 < x) := gap_deriv hu hu' hx
  rcases le_total r 1 with h|h
  · have rd : DifferentiableOn ℝ (gap u) (Icc r 1) :=
      fun x hx => (der x (hr.trans_le hx.1)).differentiableAt.differentiableWithinAt
    have anti : AntitoneOn (gap u) (Icc r 1) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc r 1) rd.continuousOn (rd.mono interior_subset)
      intro x hx
      have j : x ∈ Icc r 1 := interior_subset hx
      rw [(der x (hr.trans_le j.1)).deriv]
      exact change_down hu hu' (hr.trans_le j.1) j.2
    simpa only [start] using anti (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h
  · have rd : DifferentiableOn ℝ (gap u) (Icc 1 r) :=
      fun x hx => (der x (zero_lt_one.trans_le hx.1)).differentiableAt.differentiableWithinAt
    have mono : MonotoneOn (gap u) (Icc 1 r) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc 1 r) rd.continuousOn (rd.mono interior_subset)
      intro x hx
      have j : x ∈ Icc 1 r := interior_subset hx
      rw [(der x (zero_lt_one.trans_le j.1)).deriv]
      exact change_up hu j.1
    simpa only [start] using mono (left_mem_Icc.mpr h) (right_mem_Icc.mpr h) h

/-- Finite cutoff case, with the values of the elementary integrals
written explicitly. The infinite cutoff gives equality separately. -/
theorem one_edge (r a : ℝ) (hr : 0 < r) (ha : 0 ≤ a) :
    let u := Real.exp (-r*a)
    let t := 1-r
    let I := (1-u-r*a*u)/r^2
    let Z := (1-t*u)/r
    t*(I+a*u) - Z*Real.log Z ≤ (t+r*Real.log r)*I := by
  let u := Real.exp (-r*a)
  have h : 0 < u := Real.exp_pos _
  have j : u ≤ 1 := Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg
    (neg_nonpos.mpr hr.le) ha)
  have base := gap_nonneg h j hr
  have logu : Real.log u = -r*a := Real.log_exp _
  have norm : 1-(1-r)*u=mix u r := by unfold mix; ring
  let I := (1-u-r*a*u)/r^2
  let Z := (1-(1-r)*u)/r
  have cert : r * (((1-r)+r*Real.log r)*I -
      ((1-r)*(I+a*u)-Z*Real.log Z)) = gap u r := by
    have logZ : Real.log Z = Real.log (mix u r)-Real.log r := by
      unfold Z
      rw [norm,Real.log_div (mix_pos h j hr).ne' hr.ne']
    rw [logZ]
    unfold gap
    rw [logu]
    unfold I Z mix
    field_simp
    ring
  rw [← cert] at base
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right base hr)

/-- The transformation u = -log(1-t) converts the entropy bound
to u h'(u) <= h(u). The derivative at zero controls both signs. -/
theorem ratio_at_zero (h d : ℝ → ℝ) (base : h 0 = 0)
    (diff : ∀ x, HasDerivAt h (d x) x)
    (ineq : ∀ x, x*d x ≤ h x) (x : ℝ) : h x ≤ x*d 0 := by
  let f := fun y => h y / y
  have anti (I : Set ℝ) (convex : Convex ℝ I) (hn : ∀ y ∈ I, y ≠ 0) : AntitoneOn f I := by
    have dF (y : ℝ) (hy : y ∈ I) : HasDerivAt f ((d y*y - h y*1)/y^2) y :=
      (diff y).div (hasDerivAt_id' y) (hn y hy)
    have df : DifferentiableOn ℝ f I :=
      fun y hy => (dF y hy).differentiableAt.differentiableWithinAt
    apply antitoneOn_of_deriv_nonpos convex df.continuousOn (df.mono interior_subset)
    intro y hy
    rw [(dF y (interior_subset hy)).deriv]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith [ineq y]) (sq_nonneg _)
  rcases lt_trichotomy x 0 with hx|hx|hx
  · have limit : Tendsto f (𝓝[<] (0:ℝ)) (𝓝 (d 0)) := by
      simpa only [zero_add,base,sub_zero,smul_eq_mul,f,div_eq_mul_inv,mul_comm] using
        (diff 0).tendsto_slope_zero_left
    have hanti := anti (Iio 0) (convex_Iio 0) (fun _ hy => ne_of_lt hy)
    have lim : d 0 ≤ f x := le_of_tendsto limit (by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hx)] with y hy hxy
      exact hanti hx hy (le_of_lt hxy))
    have v := (le_div_iff_of_neg hx).mp lim
    linarith
  · simp [hx,base]
  · have limit : Tendsto f (𝓝[>] (0:ℝ)) (𝓝 (d 0)) := by
      simpa only [zero_add,base,sub_zero,smul_eq_mul,f,div_eq_mul_inv,mul_comm] using
        (diff 0).tendsto_slope_zero_right
    have hanti := anti (Ioi 0) (convex_Ioi 0) (fun _ hy => ne_of_gt hy)
    have lim : f x ≤ d 0 := ge_of_tendsto limit (by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hx)] with y hy hyx
      exact hanti hy hx (le_of_lt hyx))
    have v := (div_le_iff₀ hx).mp lim
    linarith

theorem gamma_pair (a b s m : ℝ) (ha : 0 < a) (hb : 0 < b) (hs : s < 1)
    (up : Real.log a ≤ -m*Real.log (1-s))
    (down : Real.log b ≤ -m*Real.log (1+s/(1-s))) :
    a*b ≤ 1 := by
  have p := sub_pos.mpr hs
  have f : 1 + s/(1-s) = (1-s)⁻¹ := by field_simp; ring
  rw [f,Real.log_inv] at down
  apply (Real.log_le_log_iff (mul_pos ha hb) zero_lt_one).mp
  rw [Real.log_mul ha.ne' hb.ne', Real.log_one]
  linarith

/-- From the log-moment derivative inequality obtained after tensorization
to the moment estimate. All hypotheses needed about the law remain explicit. -/
theorem moment_from_entropy (g dg : ℝ → ℝ) (base : g 0 = 0)
    (diff : ∀ t, t < 1 → HasDerivAt g (dg t) t)
    (ent : ∀ t, t < 1 → t*dg t - g t ≤
      (t+(1-t)*Real.log (1-t))*dg t) (t : ℝ) (ht : t < 1) :
    g t ≤ -Real.log (1-t)*dg 0 := by
  let f := fun u : ℝ => 1-Real.exp (-u)
  have fsmall (u : ℝ) : f u < 1 := sub_lt_self _ (Real.exp_pos _)
  have fder (u : ℝ) : HasDerivAt f (Real.exp (-u)) u := by
    simpa [f] using (((hasDerivAt_id' u).neg.exp).const_sub 1)
  have z : f 0 = 0 := by simp [f]
  have hh (u : ℝ) : HasDerivAt (fun v => g (f v)) (dg (f u)*Real.exp (-u)) u :=
    (diff (f u) (fsmall u)).comp u (fder u)
  have ineq (u : ℝ) : u * (dg (f u)*Real.exp (-u)) ≤ g (f u) := by
    have le := ent (f u) (fsmall u)
    rw [show 1-f u = Real.exp (-u) by unfold f; ring,Real.log_exp] at le
    linarith only [le]
  have result := ratio_at_zero (fun u => g (f u)) (fun u => dg (f u)*Real.exp (-u))
    (by simpa only [z] using base) hh ineq (-Real.log (1-t))
  have ft : f (-Real.log (1-t)) = t := by
    unfold f
    rw [neg_neg,Real.exp_log (sub_pos.mpr ht)]
    ring
  simpa only [ft,z,neg_zero,Real.exp_zero,mul_one] using result

theorem mandatory_edge (r : ℝ) (hr : 0 < r) :
    (1-r)*(1/r^2) - (1/r)*Real.log (1/r) =
      (1-r+r*Real.log r)*(1/r^2) := by
  rw [Real.log_div one_ne_zero hr.ne',Real.log_one]
  field_simp
  ring

end EdenGamma
end
