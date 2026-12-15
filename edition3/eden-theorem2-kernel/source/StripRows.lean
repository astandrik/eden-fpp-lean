import StripLanes
import StripPilot
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

/-! Interpretation of the complete packed row check as an ordinary
real-valued sum over distinct active directed edges. -/
noncomputable section
namespace EdenStrip
open Wide
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192
variable {n v : Nat} {p : Slot}

def active (n : Nat) : Finset Slot := slots.toFinset.filter fun p ↦ live n p

theorem member (h : p ∈ active n) : Legal p ∧ live n p = true := by
  obtain ⟨mem,on⟩ := Finset.mem_filter.mp h
  exact ⟨geometry.2.2 _ (List.mem_toFinset.mp mem),on⟩

theorem total_read (f : Slot → Nat) (small : ∀ p, ∀ i < 16384, lane (f p) i ≤ 2^48)
    (ps : List Slot) (h : ps.length ≤ 45) (nd : ps.Nodup) (ok : ∀ p ∈ ps, Legal p)
    (hn : n < 16384) :
    lane (total f ps) n = ∑ p ∈ ps.toFinset, if live n p then lane (f p) n else 0 := by
  induction ps with
  | nil => simp [total,EdenStencil.lane_zero]
  | cons p ps ih =>
    simp only [List.length_cons] at h
    obtain ⟨out,nodup⟩ := List.nodup_cons.mp nd
    have safe (i : Nat) (hi : i < 16384) :
        lane (f p &&& mask p) i + lane (total f ps) i < 2^80 := by
      have u := total_small f small ps (by omega) hi
      have v : lane (f p &&& mask p) i ≤ 2^48 := by
        rw [lane_and]
        exact Nat.le_trans Nat.and_le_left (small p i hi)
      omega
    rw [total,lane_add safe hn,selected_read (ok p (List.mem_cons_self ..)) hn,
      ih (by omega) nodup (fun q hq ↦ ok q (List.mem_cons_of_mem _ hq)),
      List.toFinset_cons,Finset.sum_insert (by simpa using out)]

theorem active_sum (f : Slot → Nat) (small : ∀ p, ∀ i < 16384, lane (f p) i ≤ 2^48)
    (hn : n < 16384) : lane (total f slots) n = ∑ p ∈ active n, lane (f p) n := by
  rw [active,Finset.sum_filter]
  exact total_read f small slots geometry.2.1 geometry.1 geometry.2.2 hn

theorem child_small (h : LatticeNums.Bounded 16384 v) (p : Slot) (i : Nat) (hi : i < 16384) :
    lane (nextVec v p) i ≤ 2^48 := by
  rw [next_read _ _ hi]
  have := lane_small h (child i p)
  omega

theorem parent_small (h : LatticeNums.Bounded 16384 v) (p : Slot) (i : Nat) (hi : i < 16384) :
    lane (allowedVec v p) i ≤ 2^48 := by
  rw [allowed_read h p hi]
  have := credit_small p
  have := h.2 i hi
  omega

theorem signed_row (ok : accepts v = true) (lo : 128 ≤ n) (hn : n < 16384) :
    10000000 + (∑ p ∈ active n, lane v (child n p)) ≤
      ∑ p ∈ active n, (lane v n + credit p) := by
  simp only [accepts,Bool.and_eq_true] at ok
  have h := LatticeNums.bounded_of_test ok.1.1.1.1
  have check := leAll_sound ok.1.1.2 ok.1.2 ok.2 (n-128) (by omega)
  have guard (i : Nat) (hi : i < 16384) :
      lane (splat 16384 10000000) i + lane (total (nextVec v) slots) i < 2^80 := by
    rw [lane_splat (by decide) hi]
    have := total_small _ (child_small h) slots geometry.2.1 hi
    have := geometry.2.1
    omega
  rw [after,before,lane_shift_right,lane_shift_right,Nat.add_sub_of_le lo,
    lane_add guard hn,lane_splat (by decide) hn,
    active_sum _ (child_small h) hn,active_sum _ (parent_small h) hn] at check
  simp only [next_read v _ hn,allowed_read h _ hn] at check
  exact check

def price (n : Nat) : ℝ := lane table n

theorem initial : price 128 = 9954419 := by
  have h := passes
  simp only [accepts,Bool.and_eq_true] at h
  unfold price
  rw [eq_of_beq h.1.1.1.2]
  norm_num

theorem numeric (lo : 128 ≤ n) (hn : n < 16384) :
    (10000000:ℝ) ≤ ∑ p ∈ active n, (price n + (credit p : ℝ) - price (child n p)) := by
  rw [Finset.sum_sub_distrib, le_sub_iff_add_le]
  unfold price
  exact_mod_cast signed_row passes lo hn

theorem active_nonempty (lo : 128 ≤ n) (hn : n < 16384) : (active n).Nonempty := by
  by_contra h
  have bad := numeric lo hn
  rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.sum_empty] at bad
  norm_num at bad

end EdenStrip
end

#print axioms EdenStrip.numeric
#print axioms EdenStrip.initial
#print axioms EdenStrip.active_nonempty
