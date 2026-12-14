import WideAffineOps
import WideProof

/-! A true affine check proves the signed inequality at every selected lane.
Neither the lane selector nor the external generator is trusted. -/
namespace Wide.Affine

variable {n x i active : Nat} {ts : Terms} {D : Int}

def Bounded (n : Nat) (ts : Terms) := ∀ t ∈ ts, ∀ i < n, lane t.2 i < 2^47

private theorem top_bit (j : Nat) :
    ((2^80 - 2^47 : Nat).testBit j = true) ↔ 47 ≤ j ∧ j < 80 := by
  rw [show (2^80 - 2^47 : Nat) = (2^33 - 1) <<< 47 by decide,
    Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one,Bool.and_eq_true,
    decide_eq_true_eq,decide_eq_true_eq]
  omega

private theorem top_zero (a : Nat) (ha : a < 2^80) :
    (a &&& (2^80 - 2^47)) = 0 ↔ a < 2^47 := by
  constructor
  · intro h
    apply Nat.lt_pow_two_of_testBit a
    intro j hj
    by_cases hj' : j < 80
    · have e := congrArg (fun z : Nat ↦ z.testBit j) h
      simpa only [Nat.testBit_and,(top_bit j).mpr ⟨hj,hj'⟩,Bool.and_true,Nat.zero_testBit]
        using e
    · exact Nat.testBit_lt_two_pow
        (ha.trans_le (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_gt hj')))
  · intro h
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and,Nat.zero_testBit]
    by_cases hj : 47 ≤ j
    · rw [Nat.testBit_lt_two_pow (h.trans_le (Nat.pow_le_pow_right (by decide) hj)),
        Bool.false_and]
    · have z := (Bool.not_eq_true _).mp (mt (top_bit j).mp (fun h ↦ hj h.1))
      rw [z,Bool.and_false]

theorem bounded_iff (n x : Nat) :
    bounded n x = true ↔ ∀ i < n, lane x i < 2^47 := by
  have cap : (2^80 - 2^47 : Nat) < 2^80 := by decide
  rw [bounded,beq_iff_eq]
  constructor
  · intro h i hi
    have e := congrArg (fun z ↦ lane z i) h
    apply (top_zero _ (lane_lt x i)).mp
    simpa only [lane_and,lane_splat cap hi,show lane 0 i = 0 by simp [lane]] using e
  · intro h
    apply eq_of_lanes
    intro i
    rw [lane_and,show lane 0 i = 0 by simp [lane]]
    by_cases hi : i < n
    · rw [lane_splat cap hi]
      exact (top_zero _ (lane_lt x i)).mpr (h i hi)
    · rw [lane_high (Rep.splat n cap).small (Nat.le_of_not_gt hi),Nat.and_zero]

theorem inputs_iff (n : Nat) (ts : Terms) : inputs n ts = true ↔ Bounded n ts := by
  simp only [inputs,List.all_eq_true,bounded_iff,Bounded]

/-- Scalar reference function for one nonnegative side. -/
def scalar (positive : Bool) (i : Nat) : Terms → Nat
  | [] => 0
  | t :: ts => weight positive t.1 * lane t.2 i + scalar positive i ts

theorem scalar_le (b : Bool) (hb : Bounded n ts) (hi : i < n) :
    scalar b i ts ≤ mass b ts * 2^47 := by
  induction ts with
  | nil => simp [scalar,mass]
  | cons t ts ih =>
    rw [scalar,mass,Nat.add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (hb t (by simp) i hi).le)
      (ih (fun u hu ↦ hb u (List.mem_cons_of_mem _ hu)))

theorem weighted_eq (b : Bool) (hb : Bounded n ts)
    (budget : mass b ts * 2^47 < 2^79) (hi : i < n) :
    lane (weighted b ts) i = scalar b i ts := by
  induction ts generalizing i with
  | nil => simp [weighted,scalar,lane]
  | cons t ts ih =>
    rw [mass,Nat.add_mul] at budget
    have ht (j) (hj : j < n) := hb t (List.mem_cons_self ..) j hj
    have rest : Bounded n ts := fun u hu ↦ hb u (List.mem_cons_of_mem _ hu)
    have right := lt_of_le_of_lt (Nat.le_add_left _ _) budget
    have left := lt_of_le_of_lt (Nat.le_add_right _ _) budget
    have restEq (j) (hj : j < n) := ih rest right hj
    have bound (j) (hj : j < n) :
        weight b t.1 * lane t.2 j ≤ weight b t.1 * 2^47 :=
      Nat.mul_le_mul_left _ (ht j hj).le
    have single (j) (hj : j < n) :
        lane (weight b t.1 * t.2) j = weight b t.1 * lane t.2 j :=
      lane_mul (fun k hk ↦ lt_of_le_of_lt (bound k hk) (left.trans (by decide))) hj
    have safe (j) (hj : j < n) :
        lane (weight b t.1 * t.2) j + lane (weighted b ts) j < 2^80 := by
      rw [single j hj,restEq j hj]
      exact lt_of_le_of_lt (Nat.add_le_add (bound j hj) (scalar_le b rest hj))
        (budget.trans (by decide))
    rw [weighted,scalar,lane_add safe hi,single i hi,restEq i hi]

theorem side_ok (b : Bool) (offset : Nat) (hb : Bounded n ts)
    (budget : mass b ts * 2^47 + offset < 2^79) :
    fits n (side n b offset ts) = true ∧
      ∀ i < n, lane (side n b offset ts) i = scalar b i ts + offset := by
  have right := lt_of_le_of_lt (Nat.le_add_left _ _) budget
  have left := lt_of_le_of_lt (Nat.le_add_right _ _) budget
  have read (j) (hj : j < n) := weighted_eq b hb left hj
  have const (j) (hj : j < n) := lane_splat (a := offset) (right.trans (by decide)) hj
  have small (j) (hj : j < n) : scalar b j ts + offset < 2^79 := by
    exact lt_of_le_of_lt (Nat.add_le_add_right (scalar_le b hb hj) _) budget
  have safe (j) (hj : j < n) : lane (weighted b ts) j + lane (splat n offset) j < 2^80 := by
    rw [read j hj,const j hj]
    exact (small j hj).trans (by decide)
  have value (j) (hj : j < n) : lane (side n b offset ts) j = scalar b j ts + offset := by
    rw [side,lane_add safe hj,read j hj,const j hj]
  refine ⟨(fits_iff _ _).mpr ?_,value⟩
  intro j hj
  rw [value j hj]
  exact small j hj

/-- Only lanes carrying all 80 selector bits are claimed. Other lanes may have
arbitrary partial masks. No range condition on the selector is needed for soundness. -/
theorem masked_le {y : Nat} (hx : fits n x = true) (hy : fits n y = true)
    (h : leAll n (x &&& active) y = true) (hi : i < n) (ha : lane active i = 2^80-1) :
    lane x i ≤ lane y i := by
  have hm : fits n (x &&& active) = true := by
    apply (fits_iff _ _).mpr
    intro j hj
    rw [lane_and]
    exact lt_of_le_of_lt Nat.and_le_left ((fits_iff _ _).mp hx j hj)
  have := leAll_sound hm hy h i hi
  rwa [lane_and,ha,Nat.and_two_pow_sub_one_of_lt_two_pow (lane_lt x i)] at this

theorem mass_abs (ts : Terms) :
    mass true ts + mass false ts = (ts.map (fun t ↦ t.1.natAbs)).sum := by
  induction ts with
  | nil => simp [mass]
  | cons t ts ih =>
    simp only [mass,List.map_cons,List.sum_cons,weight,if_true,Bool.false_eq_true,if_false]
    omega

theorem signed_sum (i : Nat) (ts : Terms) :
    (ts.map (fun t ↦ t.1 * (Int.ofNat (lane t.2 i) - K))).sum =
      (scalar true i ts : Int) - (scalar false i ts : Int) +
        ((mass false ts : Int) - (mass true ts : Int)) * K := by
  induction ts with
  | nil => simp [mass,scalar]
  | cons t ts ih =>
    rw [List.map_cons,List.sum_cons,ih]
    simp only [scalar,mass,weight,if_true,Bool.false_eq_true,if_false,Int.ofNat_eq_natCast,
      Int.natCast_add,Int.natCast_mul]
    conv_lhs => lhs; lhs; rw [← Int.toNat_sub_toNat_neg t.1]
    ring

theorem sound (hb : Bounded n ts) (h : check n active D ts = true)
    (hi : i < n) (ha : lane active i = 2^80-1) :
    D + (ts.map (fun t ↦ t.1 * (Int.ofNat (lane t.2 i) - K))).sum ≤ 0 := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at h
  have l := side_ok true (D.toNat + mass false ts * 2^46) hb (by omega)
  have r := side_ok false ((-D).toNat + mass true ts * 2^46) hb (by omega)
  have cmp := masked_le l.1 r.1 h.2 hi ha
  rw [l.2 i hi,r.2 i hi] at cmp
  rw [signed_sum,K]
  omega

theorem verify_sound (h : verify n active D ts = true)
    (hi : i < n) (ha : lane active i = 2^80-1) :
    D + (ts.map (fun t ↦ t.1 * (Int.ofNat (lane t.2 i) - K))).sum ≤ 0 := by
  rw [verify,Bool.and_eq_true,inputs_iff] at h
  exact sound h.1 h.2 hi ha

end Wide.Affine
