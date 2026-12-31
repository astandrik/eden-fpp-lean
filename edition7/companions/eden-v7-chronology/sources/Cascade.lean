import Mixed

namespace EdenCascade

/-- Two transfers with signed upper envelopes. They need no positivity
assumption, only the three local inequalities. -/
theorem sum_three {ι : Type} [Fintype ι] (next : Equiv.Perm ι)
    (A B C U V : ι → ℝ)
    (fst : ∀ i, A i ≤ U i)
    (snd : ∀ i, B i + U i/2 + U (next i)/2 ≤ V i)
    (last : ∀ i, C i + V i/2 + V (next i)/2 ≤ 0) :
    (∑ i, A i) + (∑ i, B i) + (∑ i, C i) ≤ 0 := by
  have step := EdenMixed.sum_drift A (fun i => B i - V i) U next fst
    (by intro i; linarith [snd i])
  have close := EdenMixed.sum_drift V C V next (fun _ => le_rfl) last
  rw [Finset.sum_sub_distrib] at step
  linarith only [step, close]

/-- At each level at least one of the two contained windows shares
the full maximum. The coefficient from the previous width is positive. -/
theorem two_splits (g h k z x y u v : ℝ)
    (mk : k ≤ 0) (hz : 0 < z)
    (share : g + 2*h + 4*k > 0) (cover : z ≤ x+y)
    (left : (g/2 + h)*x ≤ u) (right : (g/2 + h)*y ≤ v) :
    0 < (u+v)/2 + k*z := by
  have pc : 0 < g/2+h := by linarith
  have lc := mul_le_mul_of_nonneg_left cover pc.le
  have bound := mul_pos share hz
  linarith only [left,right,lc,bound]

/-- A signed, possibly positive residual is carried to the next level. -/
theorem tail_ceiling (q t m h start last cap : ℝ) (k : ℕ)
    (hq : 0 ≤ q) (hq1 : q < 1) (ht : 0 ≤ t) (hm : 0 ≤ m)
    (hmin : -m ≤ h) (s : start ≤ cap)
    (l : (1-q)*last + 2*t*m*q ≤ (1-q)*cap) :
    q^k * start + (1-q^k)*last - 2*k*t*q^k*h ≤ cap := by
  have aux := EdenMixed.signed_tail q t m h (start-cap) (last-cap) k
    hq hq1 ht hm hmin (sub_nonpos.mpr s) (by linarith)
  linarith only [aux]

/-- One step of the eight-mask cost check, after accounting for entry
arrows into the missing optional sites. -/
theorem eight_masks {ι : Type} [Fintype ι] (rates prices actual : ι → ℝ)
    (cost fee d W : ℝ)
    (nonneg : ∀ i, 0 ≤ rates i)
    (incident : ∀ i, actual i ≤ prices i)
    (ordinary : 0 < d)
    (ceil : cost + fee + (∑ i, rates i * prices i) ≤ (d + ∑ i, rates i)*W) :
    (cost + fee + (∑ i, rates i * actual i))/(d + ∑ i, rates i) ≤ W := by
  have pos := add_pos_of_pos_of_nonneg ordinary
    (Finset.sum_nonneg (s:=Finset.univ) (fun i _ => nonneg i))
  have sub := Finset.sum_le_sum (s:=Finset.univ)
    (fun i _ => mul_le_mul_of_nonneg_left (incident i) (nonneg i))
  exact (div_le_iff₀ pos).mpr (by linarith only [sub,ceil])

end EdenCascade
