import WideScaleOps
import WideRoundProof

/-! Proof of the exact 24-bit split and the signed 59/100 recurrence. -/
namespace Wide.Scale
open Wide.Affine

variable {n x i b offset : Nat} {f : Nat → Nat}

theorem lane_clip (x : Nat) (hi : i < n) :
    lane (clip n x) i = lane x i := by
  rw [clip,lane_and,allLanes_full hi,Nat.and_two_pow_sub_one_of_lt_two_pow (lane_lt x i)]

theorem rep_clip (n x : Nat) : Rep n (clip n x) (lane x) := by
  refine ⟨?_,fun _ hi ↦ lane_clip x hi⟩
  exact lt_of_le_of_lt Nat.and_le_right (Rep.splat n (show 2^80-1 < (2:Nat)^80 by decide)).small

theorem lane_slice (first x : Nat) (hi : i < n) :
    lane (slice n first x) i = lane x (first+i) := by
  rw [slice,lane_clip _ hi,lane_shift_right]

theorem rep_slice (n first x : Nat) : Rep n (slice n first x) (fun i ↦ lane x (first+i)) :=
  ⟨(rep_clip _ _).small,fun _ hi ↦ lane_slice first x hi⟩

private theorem drop_cap (b : Nat) : (2^(80-b) - 1 : Nat) < 2^80 := by
  have cap := Nat.pow_le_pow_right (show (0:Nat) < 2 by decide) (Nat.sub_le 80 b)
  omega

theorem lane_drop (hb : b ≤ 80) (hi : i < n) :
    lane (dropBits n x b) i = lane x i / 2^b := by
  rw [dropBits,lane_and,lane_splat (drop_cap b) hi,Nat.and_two_pow_sub_one_eq_mod,
    ← Nat.shiftRight_eq_div_pow]
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [lane,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  rw [show 80*i+(b+j) = b+(80*i+j) by omega]
  by_cases hj : b+j < 80
  · simp [hj,show j < 80-b by omega,show j < 80 by omega]
  · simp [hj,show ¬j < 80-b by omega]

theorem rep_drop (r : Rep n x f) (hb : b ≤ 80) :
    Rep n (dropBits n x b) (fun i ↦ f i / 2^b) := by
  refine ⟨lt_of_le_of_lt Nat.and_le_right (Rep.splat n (drop_cap b)).small,fun j hj ↦ ?_⟩
  rw [lane_drop hb hj,r.atLane j hj]

/-- The ceiling reciprocal overestimates 1/100 by 56 / (100 * 2^38).
Its error cannot bridge the last 1/100 when the input is below 2^31. -/
theorem reciprocal {a : Nat} (ha : a < 2^31) :
    2748779070 * a / 2^38 = a/100 := by omega

theorem divSmall_ok (r : Rep n x f) (bound : ∀ i < n, f i < 2^31) :
    Rep n (divSmall n x) (fun i ↦ f i / 100) := by
  have safe (j) (hj : j < n) : 2748779070 * f j < 2^80 := by
    have := bound j hj
    omega
  exact (rep_drop (r.mul safe) (by decide : 38 ≤ 80)).congr
    (fun j hj ↦ reciprocal (bound j hj))

/-- The remaining dividend is below 100 * 2^24 and is nonnegative. -/
theorem split_spec (a : Nat) :
    let q := (a / 2^24) / 100
    let r := a - (100*2^24)*q
    (100*2^24)*q ≤ a ∧ r < 2^31 ∧ 2^24*q + r/100 = a/100 := by
  dsimp only
  omega

theorem div100_ok (r : Rep n x f) (bound : ∀ i < n, f i < 2^54) :
    Rep n (div100 n x) (fun i ↦ f i / 100) := by
  have q := divSmall_ok (rep_drop r (by decide : 24 ≤ 80)) (by
    intro j hj
    have := bound j hj
    omega)
  have q100 := q.mul (a := 100*2^24) (by
    intro j hj
    have := bound j hj
    omega)
  have rem := r.sub q100 (fun j _ ↦ (split_spec (f j)).1)
  have lo := divSmall_ok rem (fun j _ ↦ (split_spec (f j)).2.1)
  have hi := q.mul (a := 2^24) (by
    intro j hj
    have := bound j hj
    omega)
  have res := hi.add lo (by
    intro j hj
    have := bound j hj
    have := (split_spec (f j)).2.2
    omega)
  exact res.congr fun j _ ↦ (split_spec (f j)).2.2

theorem scale_ok (r : Rep n x f) (bound : ∀ i < n, f i < 2^47) (ho : offset ≤ 99) :
    Rep n (scale n x offset) (fun j ↦ (59 * f j + (41*2^46+offset))/100) := by
  have m := r.mul (a := 59) (by
    intro j hj
    have := bound j hj
    omega)
  have v := m.add (Rep.splat n (a := 41*2^46+offset) (by omega)) (by
    intro j hj
    have := bound j hj
    omega)
  exact div100_ok v (by
    intro j hj
    have := bound j hj
    omega)

theorem signed_scale (r : Rep n x f) (bound : ∀ i < n, f i < 2^47) (ho : offset ≤ 99)
    (hi : i < n) :
    value (scale n x offset) i = (59 * value x i + offset)/100 := by
  rw [value,value,(scale_ok r bound ho).atLane i hi,r.atLane i hi]
  omega

theorem scale_bound (r : Rep n x f) (bound : ∀ i < n, f i < 2^47) (ho : offset ≤ 99) :
    ∀ i < n, lane (scale n x offset) i < 2^47 := by
  intro j hj
  rw [(scale_ok r bound ho).atLane j hj]
  have := bound j hj
  omega

end Wide.Scale
