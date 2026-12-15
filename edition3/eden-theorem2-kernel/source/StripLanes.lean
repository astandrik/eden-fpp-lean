import StripOps

namespace EdenStrip
open Wide EdenStencil
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192
variable {n v j : Nat} {p : Slot}

theorem stretch_read (v j r i : Nat) (hi : i < r*128) :
    lane (stretch v j r) i = lane v (j + i/128) := by
  induction r generalizing i j with
  | zero => omega
  | succ r ih =>
    rw [stretch,lane_or]
    by_cases h : i < 128
    · rw [lane_shift_left_zero _ _ _ h, Nat.or_zero, lane_splat (lane_lt ..) h,
        Nat.div_eq_of_lt h, Nat.add_zero]
    · have h' : 128 ≤ i := by omega
      rw [lane_shift_left _ _ _ h',lane_high (Rep.const 128 (lane_lt v j)).small h',
        Nat.zero_or,ih _ _ (by omega),show j+1+(i-128)/128 = j+i/128 by omega]

theorem next_read (v : Nat) (p : Slot) (hn : n < 16384) :
    lane (nextVec v p) n = lane v (child n p) := by
  unfold nextVec child
  split
  · exact lane_shift_right ..
  · exact stretch_read _ _ _ _ hn

theorem lane_small (h : LatticeNums.Bounded 16384 v) (i : Nat) : lane v i < 2^47 := by
  by_cases e : i < 16384
  · exact h.2 _ e
  · rw [lane_high h.1 (by omega)]
    decide

theorem credit_small (p : Slot) : credit p ≤ 5143270 := by
  unfold credit
  split <;> decide

theorem allowed_read (h : LatticeNums.Bounded 16384 v) (p : Slot) (hn : n < 16384) :
    lane (allowedVec v p) n = lane v n + credit p := by
  have hc := credit_small p
  have hs : credit p < 2^80 := by omega
  rw [allowedVec,lane_add (n:=16384) _ hn,lane_splat hs hn]
  intro i hi
  rw [lane_splat hs hi]
  have := h.2 i hi
  omega

theorem mask_read (legal : Legal p) (hn : n < 16384) :
    lane (mask p) n = if live n p then full else 0 := by
  have src : lane (test 2 14 p.1 (· == 1)) n =
      if n.testBit p.1 then full else 0 := by
    rw [test_lane (by decide) legal.1 (show n < 2^14 from hn),Nat.testBit_eq_decide_div_mod_eq]
    simp
  unfold mask live
  dsimp only
  split
  next ht =>
    have dst : lane (test 2 14 p.2 (· == 0)) n =
        if !(n.testBit p.2) then full else 0 := by
      rw [test_lane (by decide) ht (show n < 2^14 from hn),Nat.testBit_eq_decide_div_mod_eq]
      rcases (show n / 2^p.2 % 2 = 0 ∨ n / 2^p.2 % 2 = 1 by omega) with z|z <;> simp [z]
    rw [lane_and,src,dst]
    cases n.testBit p.1 <;> cases n.testBit p.2 <;> decide
  next => rw [src,Bool.and_true]

theorem selected_read (legal : Legal p) (hn : n < 16384) (a : Nat) :
    lane (a &&& mask p) n = (if live n p then lane a n else 0) := by
  rw [lane_and,mask_read legal hn]
  split
  · exact maskSelf _ (lane_lt ..)
  · exact Nat.and_zero _

theorem total_small (f : Slot → Nat) (small : ∀ p, ∀ i < 16384, lane (f p) i ≤ 2^48)
    (ps : List Slot) (h : ps.length ≤ 45) (hn : n < 16384) :
    lane (total f ps) n ≤ ps.length * 2^48 := by
  induction ps generalizing n with
  | nil => simp [total,lane_zero]
  | cons p ps ih =>
    simp only [List.length_cons] at h ⊢
    have le (i : Nat) (hi : i < 16384) : lane (f p &&& mask p) i ≤ 2^48 := by
      rw [lane_and]
      exact Nat.le_trans Nat.and_le_left (small p i hi)
    have safe (i : Nat) (hi : i < 16384) :
        lane (f p &&& mask p) i + lane (total f ps) i < 2^80 := by
      have := ih (by omega) hi
      have := le i hi
      omega
    rw [total,lane_add safe hn]
    have := ih (by omega) hn
    have := le n hn
    omega

end EdenStrip
#print axioms EdenStrip.next_read
#print axioms EdenStrip.allowed_read
#print axioms EdenStrip.mask_read
#print axioms EdenStrip.total_small
