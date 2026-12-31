import Equation21
import FitWRate

/-! A rational sufficient test for fixed-rate, simultaneous integer bounds
at any positive distance. The test never evaluates a transcendental constant. -/
noncomputable section
namespace V7Anytime
open Real EdenDistance IndependentAxis MeasureTheory EdenFitted.Rate
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 40000

def over (x : ℝ) (k : ℕ) := (k:ℝ)*(6931471808/10^10) - odd3 (2^k/x-1)

theorem dominates {x : ℝ} {k : ℕ} (hx : 0<x) (hk : x ≤ 2^k) :
    log x ≤ over x k := by
  have e := log_lb (x:=2^k/x-1) (sub_nonneg.mpr ((one_le_div hx).mpr hk))
  rw [show (1:ℝ)+(2^k/x-1)=2^k/x by ring, log_div (by positivity) hx.ne',log_pow] at e
  have q : log 2 ≤ 6931471808/10^10 := by linarith only [Real.log_two_lt_d9]
  unfold over
  linarith only [e,mul_le_mul_of_nonneg_left q (Nat.cast_nonneg k)]

theorem bottom {n : ℕ} {m x r a : ℝ} (hn : 0<n) (hm : 0<m)
    (hr : 0 ≤ r) (ray : 2*x ≤ n*m*r^2)
    (ha : a = 0 ∨ (0<a ∧ a ≤ n*m ∧ bend r ≤ odd3 (n*m/a-1))) :
    a ≤ earlyTime m x n := by
  rcases ha with rfl|⟨h,le,s⟩
  · unfold earlyTime
    positivity
  have rd : radius m x n ≤ r := by
    apply (Real.sqrt_le_iff).2
    refine ⟨hr,?_⟩
    rwa [div_le_iff₀ hm,← mul_div_assoc,div_le_iff₀ (by positivity),
      show r^2*m*n = n*m*r^2 by ring]
  have pos : 0 ≤ radius m x n := Real.sqrt_nonneg _
  have br : bend (radius m x n) ≤ bend r := by
    unfold bend
    gcongr
  have hh := log_lb (x:=n*m/a-1) (sub_nonneg.mpr ((one_le_div h).mpr le))
  rw [show (1:ℝ)+(n*m/a-1)=n*m/a by ring] at hh
  have e := (Real.le_log_iff_exp_le (by positivity : 0 < (n:ℝ)*m/a)).mp (br.trans (s.trans hh))
  rw [earlyTime,exp_neg,mul_right_comm,← div_eq_mul_inv,le_div_iff₀ (by positivity),mul_comm a,mul_comm m]
  exact (le_div_iff₀ h).mp e

theorem top {n : ℕ} {u y p t b z : ℝ}
    (hn : 0<n) (hu : 0<u) (hy : 0<y)
    (hp : 0≤p) (ht : 0≤t) (pu : n*u≤p^2) (lt : log (8*n)≤t^2)
    (yz : y≤z)
    (b1 : (p+t)^2+((n%2:ℕ):ℝ)+z ≤ b)
    (b2 : 2*((p+t)^2+((n%2:ℕ):ℝ))*z ≤ (b-((p+t)^2+((n%2:ℕ):ℝ))-z)^2) :
    lateTime (meanRate u n) y n ≤ b := by
  rw [V7Formula.shapeB hn (meanRate_pos hu hn) hy,V7Formula.shapeM hn hu]
  let M := (p+t)^2+((n%2:ℕ):ℝ)
  have mh : V7Formula.M u n ≤ M := by
    have a := (Real.sqrt_le_iff).2 ⟨hp,pu⟩
    have c := (Real.sqrt_le_iff).2 ⟨ht,lt⟩
    unfold V7Formula.M M
    gcongr
  have nz : 0≤V7Formula.M u n := by unfold V7Formula.M; positivity
  have hb : M+z≤b := b1
  have rd : √(2*V7Formula.M u n*y) ≤ b-M-z := by
    apply (Real.sqrt_le_iff).2
    refine ⟨by linarith only [hb],le_trans ?_ b2⟩
    change 2*V7Formula.M u n*y ≤ 2*M*z
    gcongr
  linarith only [mh,yz,rd]

def δ : ℝ := 1/10^5
def lowerRate : ℝ := 40169171120966/10^14
def upperRate : ℝ := 10^17/244709069338783178
def low (n : ℕ) := lower lowerRate δ n
def high (n : ℕ) := upper upperRate δ n
def Bounds (n : ℕ) (a b : ℝ) := a ≤ low n ∧ high n ≤ b
def Check (n k j : ℕ) (p t r a b : ℝ) : Prop :=
  let m := lowerRate
  let x := (8:ℝ)*n
  let y := (2:ℝ)*n*(n+1)/δ
  let z := over y j
  let M := (p+t)^2+((n%2:ℕ):ℝ)
  0<n ∧ x≤2^k ∧ y≤2^j ∧ 0≤p ∧ 0≤t ∧ 0≤r ∧
  (n:ℝ)*upperRate ≤ p^2 ∧ over x k ≤ t^2 ∧
  2*(over x k + z) ≤ (n:ℝ)*m*r^2 ∧
  (a=0 ∨ (0<a ∧ a ≤ n*m ∧ bend r ≤ odd3 (n*m/a-1))) ∧
  M+z ≤ b ∧ 2*M*z ≤ (b-M-z)^2

theorem checked {n k j : ℕ} {p t r a b : ℝ} (h : Check n k j p t r a b) : Bounds n a b := by
  unfold Check at h
  dsimp only at h
  obtain ⟨hn,hk,hj,hp,ht,hr,hp2,ht2,hr2,ha,hb,hb2⟩ := h
  have hd : 0<δ := by norm_num [δ]
  have hlog := dominates (by positivity) hk
  have hy := dominates (by positivity) hj
  have hz := pointLog_pos hn hd (by norm_num [δ])
  constructor
  · apply bottom hn (by norm_num [lowerRate]) hr _ ha
    exact (mul_le_mul_of_nonneg_left (add_le_add hlog hy) (by norm_num : (0:ℝ) ≤ 2)).trans hr2
  · exact top hn (by norm_num [upperRate]) hz hp ht hp2 (hlog.trans ht2) hy hb hb2

theorem simultaneous (lo : lowerRate ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upperRate) :
    1-δ ≤ law.real {w | ∀ n : ℕ, 0<n →
      low n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ high n} :=
  varying (m:=fun _ ↦ lowerRate) (u:=fun _ ↦ upperRate)
    (fun _ _ ↦ ⟨by norm_num [lowerRate],lo,hi⟩) (by norm_num [δ]) (by norm_num [δ])

end V7Anytime
#print axioms V7Anytime.dominates
#print axioms V7Anytime.bottom
#print axioms V7Anytime.top
#print axioms V7Anytime.checked
#print axioms V7Anytime.simultaneous
