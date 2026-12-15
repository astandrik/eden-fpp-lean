import StripRows

/-! Address arithmetic for the two occupied rows. -/
namespace EdenStrip
variable {n j r : Nat} {p : Slot}
set_option maxHeartbeats 2400000

theorem set_bit (off : n.testBit j = false) : 2^j + n = (2^j ||| n) := by
  let a := n / 2^(j+1)
  let b := n % 2^(j+1)
  have he : n = 2^(j+1)*a + b := (Nat.div_add_mod n _).symm
  have hb : b < 2^(j+1) := Nat.mod_lt _ (Nat.two_pow_pos _)
  have lower : b < 2^j := by
    by_contra h
    have hh := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt (Nat.le_of_not_gt h) hb
    simp [b,Nat.testBit_mod_two_pow,off] at hh
  have b' : 2^j+b < 2^(j+1) := by rw [Nat.pow_succ]; omega
  have lb : 2^j + b = (2^j ||| b) := by
    rw [Nat.add_comm,Nat.or_comm,Nat.or_two_pow_eq_add_of_lt lower]
  calc
    2^j+n = 2^(j+1)*a + (2^j+b) := by omega
    _ = (2^(j+1)*a ||| (2^j+b)) := Nat.two_pow_add_eq_or_of_lt b' _
    _ = (2^j ||| n) := by
      conv_rhs => rw [he,Nat.two_pow_add_eq_or_of_lt hb]
      rw [lb, ← Nat.or_assoc,Nat.or_comm (2^(j+1)*a),Nat.or_assoc]

theorem set_read (off : n.testBit j = false) :
    (2^j + n).testBit r = true ↔ j = r ∨ n.testBit r = true := by
  rw [set_bit off,Nat.testBit_or,Nat.testBit_two_pow]
  simp

theorem move_source (h : p ∈ active n) : n.testBit p.1 = true ∧ p.1 < 14 := by
  obtain ⟨le,on⟩ := member h
  exact ⟨(Bool.and_eq_true _ _ |>.mp on).1,le.1⟩

theorem move_off (h : p ∈ active n) (internal : p.2 < 14) : n.testBit p.2 = false := by
  have on := (member h).2
  simp [live,internal] at on
  exact on.2

theorem front_off (hn : n < 16384) (adv : 14 ≤ p.2) : (n/128).testBit (p.2-7) = false := by
  apply Nat.testBit_lt_two_pow
  exact Nat.lt_of_lt_of_le (by omega : n/128 < 2^7)
    (Nat.pow_le_pow_right (by decide) (by omega))

theorem child_bounds (h : p ∈ active n) (lo : 128 ≤ n) (hn : n < 16384) :
    128 ≤ child n p ∧ child n p < 16384 := by
  have hp := (member h).1.2.1
  unfold child
  split
  next hi =>
    refine ⟨Nat.le_trans lo (Nat.le_add_left ..),?_⟩
    rw [set_bit (move_off h hi)]
    exact Nat.or_lt_two_pow (n:=14) (Nat.pow_lt_pow_right (by decide) hi) hn
  next ha =>
    have hl : 2^7 ≤ 2^(p.2-7) := Nat.pow_le_pow_right (by decide) (by omega)
    have hu : 2^(p.2-7) < 2^14 := Nat.pow_lt_pow_right (by decide) (by omega)
    refine ⟨by omega,?_⟩
    rw [set_bit (front_off hn (by omega : 14 ≤ p.2))]
    exact Nat.or_lt_two_pow hu (by omega)

theorem internal_more (h : p.2 < 14) : n < child n p := by
  rw [child,if_pos h]
  have : 0 < 2^p.2 := Nat.two_pow_pos _
  omega

theorem front_exists (lo : 128 ≤ n) (hn : n < 16384) :
    ∃ r : Nat, 7 ≤ r ∧ r < 14 ∧ n.testBit r = true := by
  obtain ⟨r,hr,hb⟩ := Nat.exists_ge_and_testBit_of_ge_two_pow (show 2^7 ≤ n from lo)
  refine ⟨r,hr,?_,hb⟩
  have hi := Nat.ge_two_pow_of_testBit hb
  by_contra h
  have bad : 2^14 ≤ 2^r := Nat.pow_le_pow_right (by decide) (by omega)
  omega

theorem internal_read (h : p ∈ active n) (hi : p.2 < 14) (r : Nat) :
    (child n p).testBit r = true ↔ p.2 = r ∨ n.testBit r = true := by
  rw [child,if_pos hi]
  exact set_read (move_off h hi)

theorem jump_read (hn : n < 16384) (ha : 14 ≤ p.2) (r : Nat) :
    (child n p).testBit r = true ↔ p.2-7 = r ∨ n.testBit (7+r) = true := by
  rw [child,if_neg (Nat.not_lt.mpr ha),set_read (front_off hn ha)]
  rw [show n/128 = n >>> 7 by rw [Nat.shiftRight_eq_div_pow],Nat.testBit_shiftRight]

end EdenStrip
#print axioms EdenStrip.child_bounds
#print axioms EdenStrip.internal_read
#print axioms EdenStrip.jump_read
