import Mathlib

/-!
The algebra of the width lift. Local generator identities, positivity and
the large-height forms are explicit hypotheses. This does not certify a
new numerical endpoint or rule out an inequality.
-/

namespace EdenLift
def oneSide (c g i x f : ℝ) : ℝ := i + 2*x - c*g + f
noncomputable def newTransfer (f g r l : ℝ) := (f+g+r-l)/2
theorem reversal (f g r l : ℝ) :
    newTransfer (-g) (-f) l r = -newTransfer f g r l := by
  unfold newTransfer
  ring

theorem lift_one (c gp gs ip is' fp fs r l x i' x' : ℝ)
    (internal : 2*i' = ip+is'+r+l)
    (external : 2*x'=x) :
    2 * oneSide c ((gp+gs)/2) i' x' (newTransfer fp fs r l) =
    oneSide c gp ip r fp + oneSide c gs is' x fs := by
  unfold oneSide newTransfer
  linarith

theorem two_sides (e e' a b c d : ℝ) (left : 2*e=a+b) (right : 2*e'=c+d) :
    e+e' = ((a+d)+(b+c))/2 := by linarith

/-- After taking three heights the constant and exponential terms vanish. -/
def shape (u ρ a b c : ℝ) (k : ℕ) := a*u*ρ^k - b*k + c
def diff (ρ : ℝ) (f : ℕ → ℝ) := f 2 - (1+ρ)*f 1 + ρ*f 0

theorem second_diff (u ρ a b c : ℝ) :
    diff ρ (shape u ρ a b c) = (ρ-1)*b := by
  unfold diff shape
  norm_num
  ring

/-- A folded identity would impose the same slope on both ends. -/
theorem incompatible (u ρ g t a b c d e f h j : ℝ)
    (hr : 1 < ρ) (hg : 0 < g)
    (left : ∀ i : ℕ, i ≤ 2 →
        shape u ρ a (2*t) b i = shape u ρ c g d i)
    (right : ∀ i : ℕ, i ≤ 2 →
        shape u ρ e (2*t) f i = shape u ρ h (ρ*g) j i) :
    False := by
  have cmp (α β γ δ ε ζ : ℝ) (same : ∀ i : ℕ, i ≤ 2 →
      shape u ρ α β γ i = shape u ρ δ ε ζ i) : β = ε := by
    have eq : diff ρ (shape u ρ α β γ) = diff ρ (shape u ρ δ ε ζ) := by
      unfold diff
      rw [same 0 (by decide), same 1 (by decide), same 2 (by decide)]
    rw [second_diff,second_diff] at eq
    exact mul_left_cancel₀ (ne_of_gt (sub_pos.mpr hr)) eq
  have l := cmp _ _ _ _ _ _ left
  have r := cmp _ _ _ _ _ _ right
  have bad : g < ρ*g := by simpa using mul_lt_mul_of_pos_right hr hg
  exact bad.ne (l.symm.trans r)
end EdenLift
