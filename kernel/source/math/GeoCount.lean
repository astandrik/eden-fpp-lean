import GeoRates

/-! Source disjointness implies that the claimed rate can be supplied by
different directions. A single tag may occupy several positions. Only one
additional clock is claimed in that case. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000

variable {x y s t g p d j m : Nat}

def One (z : Nat) := z = 0 ∨ z = 2^z.log2

private theorem controls :
    ∀ p : Fin 78, ∀ d : Fin 4,
      let a := arm (2^p.val) d.val
      a = 0 ∨ a = 2^a.log2 := by decide +kernel

theorem arm_one (hp : p < 78) (hd : d < 4) : One (arm (2^p) d) :=
  controls ⟨p,hp⟩ ⟨d,hd⟩

theorem hit_single {p x : Nat} :
    (2^p &&& x) ≠ 0 ↔ x.testBit p = true := by
  constructor
  · intro hn
    by_contra nf
    apply hn
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and,Nat.testBit_two_pow,Nat.zero_testBit]
    by_cases h : p=j
    · subst j; simp [show x.testBit p = false by simpa using nf]
    · simp [h]
  · intro on eq
    have h := congrArg (fun z : Nat ↦ z.testBit p) eq
    simp [on] at h

private theorem union_one {a : Nat} (ha : One a) (free : (x &&& y) = 0) :
    flag (a &&& (x ||| y)) = flag (a &&& x) + flag (a &&& y) := by
  rw [Nat.and_or_distrib_left]
  by_cases hx : (a &&& x) = 0
  · simp [hx,flag]
  have hy : (a &&& y) = 0 := by
    rcases ha with ha|ha
    · simp [ha]
    by_contra bad
    rw [ha] at hx bad
    have h := congrArg (fun z : Nat ↦ z.testBit a.log2) free
    simp only [Nat.testBit_and,hit_single.mp hx,hit_single.mp bad,Bool.true_and,
      Nat.zero_testBit] at h
    contradiction
  simp [hy,flag]

def quantity (v x : Nat) :=
  flag (arm v 0 &&& x) + flag (arm v 1 &&& x) +
  flag (arm v 2 &&& x) + flag (arm v 3 &&& x)

theorem quantity_zero (v : Nat) : quantity v 0 = 0 := by simp [quantity,flag]

private theorem disjoint_sum (hp : p < 78) (h : (x &&& y) = 0) :
    quantity (2^p) (x ||| y) = quantity (2^p) x + quantity (2^p) y := by
  rw [quantity,quantity,quantity,
    union_one (arm_one hp (by decide : 0<4)) h,union_one (arm_one hp (by decide : 1<4)) h,
    union_one (arm_one hp (by decide : 2<4)) h,union_one (arm_one hp (by decide : 3<4)) h]
  omega

private theorem tag_le (s v j : Nat) : useTag s v j ≤ quantity v (tag s j) := by
  unfold useTag arms quantity
  by_cases h : (tag s j &&& (arm v 0 ||| arm v 1 ||| arm v 2 ||| arm v 3)) = 0
  · rw [flag,if_pos h]
    exact Nat.zero_le _
  rw [Nat.and_comm] at h
  simp only [Nat.and_or_distrib_right,Nat.or_eq_zero_iff] at h
  unfold flag
  split_ifs <;> omega

private theorem read_extra (a b c : Nat) (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1) :
    ((a+2*b+4*c).testBit 0 = true ↔ a = 1) ∧
    ((a+2*b+4*c).testBit 1 = true ↔ b = 1) ∧
    ((a+2*b+4*c).testBit 2 = true ↔ c = 1) := by
  simp only [Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq]
  omega

theorem extra_flag (eq : extra g = extraBits s (target g)) (hj : j < 3) :
    (extra g).testBit j = true ↔ useTag s (target g) j = 1 := by
  rw [eq,extraBits]
  have h := read_extra (useTag s (target g) 0) (useTag s (target g) 1)
    (useTag s (target g) 2) (flag_le _) (flag_le _) (flag_le _)
  have cases : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases cases with rfl|rfl|rfl
  · exact h.1
  · exact h.2.1
  · exact h.2.2

private def opt (s m j : Nat) := if m.testBit j then tag s j else 0

private theorem additional_le (eq : extra g = extraBits s (target g)) (hj : j < 3) :
    additional g m j ≤ quantity (target g) (opt s m j) := by
  unfold additional
  split
  next h =>
    rw [Bool.and_eq_true] at h
    obtain ⟨a,b⟩ := h
    rw [opt,if_pos b,← (extra_flag eq hj).mp a]
    exact tag_le _ _ _
  next => exact Nat.zero_le _

private theorem opt_pairs (free : DisjointTags s) (m : Nat) :
    (base s &&& opt s m 0) = 0 ∧ ((base s ||| opt s m 0) &&& opt s m 1) = 0 ∧
    ((base s ||| opt s m 0 ||| opt s m 1) &&& opt s m 2) = 0 := by
  simp only [DisjointTags,Nat.or_eq_zero_iff,Nat.and_or_distrib_left] at free
  obtain ⟨⟨⟨⟨x₀,x₁⟩,x₂⟩,⟨a₁,a₂⟩⟩,b₂⟩ := free
  unfold opt
  split_ifs <;> simp [Nat.and_or_distrib_right,x₀,x₁,x₂,a₁,a₂,b₂]

theorem rate_le (ok : Good s t g) (live : target g ≠ 0) (m : Nat) :
    rate g m ≤ quantity (target g) (mask s m) := by
  have hp := (Nat.log2_lt live).mpr (target_lt g)
  have hs {x y : Nat} (h : (x &&& y) = 0) :
      quantity (target g) (x ||| y) = quantity (target g) x + quantity (target g) y := by
    rw [ok.single live]
    exact disjoint_sum hp h
  obtain ⟨a,b,c⟩ := opt_pairs ok.disjoint m
  unfold rate
  split
  · exact Nat.zero_le _
  change _ ≤ quantity (target g) (base s ||| opt s m 0 ||| opt s m 1 ||| opt s m 2)
  rw [hs c,hs b,hs a,ok.baseRate]
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.le_refl _)
    (additional_le ok.tagRate (by decide : 0<3))) (additional_le ok.tagRate (by decide : 1<3)))
      (additional_le ok.tagRate (by decide : 2<3))

end WideGeo
