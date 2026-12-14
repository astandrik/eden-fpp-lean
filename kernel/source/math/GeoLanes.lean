import WideGeoOps
import WideProof

/-! Interpretation of parallel selectors and bounded 640-bit arithmetic. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000

variable {n x y a b i j k : Nat}

theorem item_lt (x i : Nat) : item x i < 2^640 := Wide.Width.lane_lt 639 x i
theorem item_and (x y i : Nat) :
    item (x &&& y) i = (item x i &&& item y i) := Wide.Width.lane_and 639 x y i
theorem item_or (x y i : Nat) :
    item (x ||| y) i = (item x i ||| item y i) := Wide.Width.lane_or 639 x y i
theorem item_xor (x y i : Nat) :
    item (x ^^^ y) i = (item x i ^^^ item y i) := Wide.Width.lane_xor 639 x y i
theorem item_zero (i : Nat) : item 0 i = 0 := Wide.Width.lane_zero 639 i
theorem item_rep (ha : a < 2^640) (hi : i < n) :
    item (rep n a) i = a := Wide.Width.lane_splat (p:=639) ha hi

theorem item_add (bound : ∀ j < n, item x j + item y j < 2^640) (hi : i < n) :
    item (x+y) i = item x i + item y i := Wide.Width.lane_add (p:=639) bound hi
theorem item_mul (bound : ∀ j < n, a * item x j < 2^640) (hi : i < n) :
    item (a*x) i = a * item x i := Wide.Width.lane_mul (p:=639) bound hi

theorem item_left (hk : k ≤ 640) (hx : ∀ j < n, item x j < 2^(640-k)) (hi : i < n) :
    item (x <<< k) i = item x i <<< k := by
  rw [Nat.shiftLeft_eq,Nat.mul_comm,Nat.shiftLeft_eq,Nat.mul_comm (item x i)]
  apply item_mul _ hi
  intro j hj
  have e := Nat.mul_lt_mul_of_pos_left (hx j hj) (Nat.two_pow_pos k)
  rw [← Nat.pow_add,Nat.add_sub_of_le hk] at e
  exact e

theorem item_bit (x i r : Nat) :
    (item x i).testBit r = (decide (r < 640) && x.testBit (640*i+r)) := by
  change (((x >>> (640*i)) % (2^640:Nat)).testBit r) = _
  rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]

theorem extract_lt (x k b : Nat) : extract x k b < 2^b :=
  Nat.mod_lt _ (Nat.two_pow_pos _)

theorem base_lt (x : Nat) : base x < 2^65 := extract_lt x _ _
theorem tag_lt (x j : Nat) : tag x j < 2^65 := extract_lt x _ _
theorem target_lt (x : Nat) : target x < 2^78 := extract_lt x _ _

theorem item_fields (x : Nat) (hab : a+b ≤ 640) (hi : i < n) :
    item (fields n x a b) i = extract (item x i) a b := by
  have cap : 2^b-1 < (2:Nat)^640 := by
    have := Nat.pow_le_pow_right (by decide : (0:Nat)<2) (by omega : b ≤ 640)
    omega
  rw [fields,item_and,item_rep cap hi,Nat.and_two_pow_sub_one_eq_mod,extract]
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [Nat.testBit_mod_two_pow,item_bit,Nat.testBit_shiftRight]
  by_cases hj : j < b
  · rw [show 640*i+(a+j)=a+(640*i+j) by omega]
    simp [hj,show j < 640 by omega,show a+j < 640 by omega]
  · simp [hj]

theorem item_core (s : Nat) (hi : i < n) : item (core n s) i = base (item s i) :=
  item_fields s (by decide : 24+65 ≤ 640) hi

theorem item_special (s : Nat) (hj : j < 3) (hi : i < n) :
    item (special n s j) i = tag (item s i) j :=
  item_fields s (by omega : 89+65*j+65 ≤ 640) hi

theorem item_mask (g : Nat) (hk : k < 640) (hi : i < n) :
    item (m640 * fields n g k 1) i = if (item g i).testBit k then m640 else 0 := by
  have u : ∀ j < n, m640 * item (fields n g k 1) j < 2^640 := by
    intro j hj
    rw [item_fields g hk hj]
    have := extract_lt (item g j) k 1
    unfold m640
    omega
  rw [item_mul u hi,item_fields g hk hi]
  have entry (z : Nat) : extract z k 1 = if z.testBit k then 1 else 0 := by
    rw [extract,Nat.shiftRight_eq_div_pow,Nat.testBit_eq_decide_div_mod_eq]
    split <;> simp_all only [decide_eq_true_eq]
    omega
  rw [entry]
  split <;> simp

theorem item_mux (g x y : Nat) (hk : k < 640) (hi : i < n) :
    item (mux n g k x y) i = if (item g i).testBit k then item x i else item y i := by
  rw [mux,item_xor,item_and,item_xor,item_mask g hk hi]
  split
  · rw [Nat.and_two_pow_sub_one_of_lt_two_pow (Nat.xor_lt_two_pow (item_lt x i) (item_lt y i)),
      Nat.xor_comm (item x i) (item y i),← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
  · simp

def flag (x : Nat) := if x = 0 then 0 else 1

theorem hit_item (bound : ∀ j < n, item x j < 2^78) (hi : i < n) :
    item (hit n x) i = flag (item x i) := by
  have cap : (2^79-1:Nat)< 2^640 := by decide
  have ok (j) (hj : j < n) : item x j + item (rep n (2^79-1)) j < 2^640 := by
    rw [item_rep cap hj]
    have := bound j hj
    omega
  rw [hit,item_fields _ (by decide : 79+1 ≤ 640) hi,item_add ok hi,item_rep cap hi,
    extract,Nat.shiftRight_eq_div_pow,flag]
  have := bound i hi
  split <;> omega

theorem source_leader (h : leader n x = true) (hi : i < n) : base (item x i) % 8192 ≠ 0 := by
  have eq := congrArg (fun z ↦ item z i) (beq_iff_eq.mp h)
  have bound (j) (hj : j < n) : item (fields n x 24 13) j < 2^78 := by
    rw [item_fields _ (by decide : 24+13 ≤ 640) hj]
    exact (extract_lt ..).trans (by decide)
  change item (hit n (fields n x 24 13)) i = item (Wide.Width.ones 639 n) i at eq
  rw [hit_item bound hi,item_fields _ (by decide : 24+13 ≤ 640) hi,
    show item (Wide.Width.ones 639 n) i = 1 from Wide.Width.lane_ones 639 hi] at eq
  unfold base extract
  rw [show (8192:Nat) = 2^13 by decide,Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by decide))]
  intro z
  change extract (item x i) 24 13 = 0 at z
  exact absurd (show flag (extract (item x i) 24 13) = 0 by rw [flag,if_pos z]) (by omega)

private theorem power {t : Nat} (small : t < 2^78) (live : t ≠ 0)
    (h : (t &&& (t+(2^79-1))) = 0) : t = 2^t.log2 := by
  have lo := Nat.log2_self_le live
  have hi := (Nat.log2_lt live).mpr small
  by_contra bad
  have l : 2^t.log2 ≤ t-1 := by omega
  have r : t-1 < 2^(t.log2+1) := (Nat.sub_le ..).trans_lt Nat.lt_log2_self
  have eq := congrArg (fun z : Nat ↦ z.testBit t.log2) h
  have e : t+(2^79-1) = 2^79+(t-1) := by omega
  simp only [Nat.testBit_and,e,Nat.testBit_two_pow_add_gt (by omega : t.log2 < 79),
    Nat.testBit_log2 live,Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt l r,
    Bool.true_and,Nat.zero_testBit] at eq
  contradiction

theorem single_item (h : single n x = true) (hi : i < n) (live : target (item x i) ≠ 0) :
    target (item x i) = 2^(target (item x i)).log2 := by
  have cap : (2^79-1:Nat) < 2^640 := by decide
  have ok (j) (hj : j < n) :
      item (fields n x 0 78) j + item (rep n (2^79-1)) j < 2^640 := by
    rw [item_fields _ (by decide : 0+78 ≤ 640) hj,item_rep cap hj]
    have := extract_lt (item x j) 0 78
    omega
  unfold single at h
  have eq := congrArg (fun z ↦ item z i) (beq_iff_eq.mp h)
  simp only [item_and,item_add ok hi,item_fields _ (by decide : 0+78 ≤ 640) hi,
    item_rep cap hi,item_zero] at eq
  exact power (target_lt _) live eq

end WideGeo
