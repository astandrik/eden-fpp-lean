import X6Pieces

/-! Optional small-memory check of disjoint row intervals of a large class.
The incoming catalogue is partitioned by its actual integer index. Different
subintervals may use arbitrary price formulas for the same admissible rays. -/
namespace Signed1184.Segment
open Poly Scan Screen Digits Finset
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 24000
set_option exponentiation.threshold 1000000

def center (n : ℕ) := rep 160 (1 <<< 159) (148*n)
def selection (d n : ℕ) :=
  rep (160*148) (rep 160 (1 <<< 159) (78+d) <<< (160*25)) n
def pass (d n : ℕ) (p : ℤ) : Bool :=
  ((p+center n).toNat &&& selection d n) == selection d n
def pay (n v : ℕ) : ℕ := v &&& rep 160 (2^92-1) (148*n)
def charge (n v s t : ℕ) : ℤ := digit 160 (pay n v) (148*t+s)

theorem center_eq (n : ℕ) : (center n : ℤ) = plane n (fun _ _ ↦ 2^159) := by
  rw [center,rep_eq (by decide) (by decide),place_plane (by decide)]
  rfl

theorem flag {d s t n : ℕ} (hd : d ≤ 20) (hs : s < 78+d) (ht : t < n) :
    (selection d n).testBit (160*(148*t+(25+s)) + 159) = true := by
  have h : (1:ℕ) <<< 159 < 2^160 := by decide
  have e : Packed1184.place 160 (1 <<< 159) (78+d) <<< (160*25) < 2^(160*148) := by
    rw [Nat.shiftLeft_eq]
    refine (Nat.mul_lt_mul_of_pos_right (Packed1184.place_size _ _ _ h)
      (by positivity : 0 < (2:ℕ)^(160*25))).trans_le ?_
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  rw [selection,rep_eq (by decide) h,rep_eq (by decide) e]
  conv => lhs;arg 2;rw [show 160*(148*t+(25+s))+159=160*148*t+(160*25+(160*s+159))by omega]
  apply has _ _ _ _ _ ht
  rw [Nat.testBit_shiftLeft,decide_eq_true (by omega),Bool.true_and]
  rw [show 160*25+(160*s+159)-160*25 = 160*s+159 by omega]
  exact has _ _ _ _ _ hs (by decide)

theorem safe {d n : ℕ} {p : ℤ} {f : Family} (hd : d ≤ 20)
    (bound : ∀ s < 148, ∀ t < n, |f s t| < 2^159)
    (eq : p = plane n f)
    (ok : pass d n p = true) : ∀ t < n, ∀ s < 78+d, 0 ≤ f (25+s) t := by
  intro t ht s hs
  let e : Plane.Expansion 160 148 n (p+center n).toNat :=
    Series.expansion _ _ _ _ (by decide) f bound (by rw [eq,center_eq];rfl)
  have hit : (p+center n).toNat &&& selection d n = selection d n := eq_of_beq ok
  have h := high_bit (by decide : 0 < 160) hit (flag hd hs ht)
  rw [Nat.mul_add, ← Nat.mul_assoc] at h
  have z := Plane.transfer (by decide) e (25+s) t (by omega) ht h
  change 0 ≤ f ((148*t+(25+s))%148) ((148*t+(25+s))/148) at z
  rw [Nat.add_comm (148*t),Nat.add_mul_mod_self_left,
    Nat.mod_eq_of_lt (by omega),Nat.add_mul_div_left _ _ (by decide),
    Nat.div_eq_of_lt (by omega : 25+s<148),zero_add] at z
  exact z

theorem charge_bound (n v s t : ℕ) (hs : s < 148) (ht : t < n) :
    |charge n v s t| ≤ 2^92 := by
  have h : 148*t+s < 148*n := by omega
  have e := masked_digit (by decide : 0 < 160) (by decide : 2^92-1 < (2:ℕ)^160) v h
  rw [abs_of_nonneg (show 0 ≤ charge n v s t from Int.natCast_nonneg _)]
  unfold charge pay
  omega

theorem pay_eq (n v : ℕ) : (pay n v : ℤ) = plane n (charge n v) :=
  as_plane (masked_size (by decide) (by decide) _ _)

def discount (A : Input) (z : ℕ → ℕ) (n j s t : ℕ) :=
  ∑ k ∈ range A.count, A.basis k j * charge n (z k) s t
def total (A : Input) (z : ℕ → ℕ) (n j : ℕ) :=
  (List.range A.count).foldl (fun a k ↦
    let v := A.basis k j
    if v == 0 then a else a + v * (pay n (z k) : ℤ)) 0
def test (A : Input) (z : ℕ → ℕ) (E : Ink) (n d j : ℕ) : Bool :=
  A.empty j || pass d n (photo E d (A.record j) - total A z n j)

theorem bound (A : Input) (z : ℕ → ℕ) (hn : A.count ≤ 80)
    (n j s t : ℕ) (hs : s < 148) (ht : t < n) :
    |discount A z n j s t| ≤ 2^152 := by
  unfold discount
  refine (abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ _ ∈ range A.count, ((2:ℤ)^53 * 2^92) := by
      refine sum_le_sum fun k _ ↦ ?_
      rw [abs_mul]
      exact mul_le_mul (val_bound _ _ _) (charge_bound n _ _ _ hs ht) (abs_nonneg _)
        (by positivity)
    _ ≤ _ := by rw [sum_const,card_range,nsmul_eq_mul]; omega

theorem total_eq (A : Input) (z : ℕ → ℕ) (n j : ℕ) :
    total A z n j = plane n (discount A z n j) := by
  have eq : total A z n j = ∑ k ∈ range A.count, A.basis k j * (pay n (z k) : ℤ) := by
    have le (a : ℤ) (k : ℕ) :
        (if A.basis k j == 0 then a else a + A.basis k j * (pay n (z k) : ℤ)) =
          a + A.basis k j * (pay n (z k) : ℤ) := by
      split
      · rename_i h
        rw [eq_of_beq h, zero_mul, add_zero]
      · rfl
    have he : (List.range A.count).toFinset = range A.count := by ext; simp
    unfold total
    simp only [le]
    rw [← he,List.sum_toFinset _ List.nodup_range, List.sum_eq_foldl,List.foldl_map]
  rw [eq]
  simp only [pay_eq,plane,Series.grid,discount,mul_sum,sum_mul]
  rw [sum_comm (s := range A.count) (t := range n)]
  refine sum_congr rfl fun t _ ↦ ?_
  rw [sum_comm (s := range A.count) (t := range 148)]
  refine sum_congr rfl fun s _ ↦ sum_congr rfl fun k _ ↦ ?_
  ring

def supported (d : ℕ) (A : Input) (base n : ℕ) : Prop :=
  ∀ t < n, ∀ s < 78+d, ∃ p : Column, (∀ i < A.count, 0 ≤ p i) ∧
    ∀ j < 159, (∑ i ∈ range A.count, A.basis i j * p i) ≤
      adjusted d (A.record j) (base+t) s

theorem checked {base n : ℕ} {E : Ink} (he : Valid base n E) (d : ℕ) (hd : d ≤ 20)
    (A : Input) (hn : A.count ≤ 80) (z : ℕ → ℕ)
    (tests : Pieces.take 0 159 (test A z E n d) = true) : supported d A base n := by
  intro t ht s hs
  refine ⟨fun i ↦ charge n (z i) (25+s) t, fun _ _ ↦ Int.natCast_nonneg _, ?_⟩
  intro j hj
  change discount A z n j (25+s) t ≤ _
  have ok := Pieces.apply_span tests j hj
  rw [test,Bool.or_eq_true] at ok
  rcases ok with easy | tested
  · simp only [Input.empty,Bool.and_eq_true,List.all_eq_true,List.mem_range,beq_iff_eq] at easy
    have e : discount A z n j (25+s) t = 0 :=
      sum_eq_zero fun k hk ↦ by rw [easy.2 k (mem_range.mp hk),zero_mul]
    rw [e]
    simp [Input.record,adjusted,pad,Scan.pos,Scan.neg,Screen.val,easy.1]
  · apply sub_nonneg.mp
    have check : ∀ s < 148, ∀ t < n,
        |pixel base d (A.record j) s t - discount A z n j s t| < 2^159 := by
      intro a ha b hb
      have p := pixel_bound (A.record_tiny d j) base a b
      have q := bound A z hn n j a b ha hb
      exact (abs_sub _ _).trans_lt (lt_of_le_of_lt (add_le_add p q) (by decide))
    have eq : photo E d (A.record j) - total A z n j =
        plane n (fun s t ↦ pixel base d (A.record j) s t - discount A z n j s t) := by
      rw [photo_eq he,total_eq,plane_sub]
    have v := safe hd check eq tested t ht s hs
    rw [pixel_eq _ _ _ _ _ (by omega)] at v
    exact v

theorem join {d base m n : ℕ} {A : Input}
    (left : supported d A base m) (right : supported d A (base+m) n) :
    supported d A base (m+n) := by
  intro i hi
  by_cases h : i < m
  · exact left i h
  · have e := right (i-m) (by omega)
    rwa [show base+m+(i-m)=base+i by omega] at e

theorem finish {E : Ink} (he : Valid 0 828 E) (d : ℕ) (A : Input)
    (rays : Pieces.take 0 A.count (A.rowOK E) = true)
    (proof : supported d A 0 828) :
    Ray.reduced d 0 (fun i j ↦ A.record j i) := by
  have pos (k : ℕ) (hk : k < A.count) : Ray.eligible 0 (A.basis k) :=
    tested_vector he (Pieces.apply_span rays k hk)
  intro l r hl hr
  obtain ⟨p,nonneg,dom⟩ := proof _ (code_lt l) _ (slide_lt hl)
  have witness : Ray.eligible 0
      (fun j ↦ ∑ i ∈ range (nx d), A.record j i * weight d l i) := by
    apply Ray.cone A.basis (fun i ↦ unit * p i) pos
    · exact fun _ h ↦ mul_nonneg unit_pos.le (nonneg _ h)
    intro j hj
    have h := dom j hj
    rw [zero_add] at h
    have q := mul_le_mul_of_nonneg_left h unit_pos.le
    refine le_trans ?_ (q.trans (adjust_le d l (A.record j)))
    rw [mul_sum]
    exact sum_le_sum fun _ _ ↦ le_of_eq (by ring)
  have w := witness r hr
  simp only [sum_mul,mul_sum] at w ⊢
  rw [sum_comm] at w
  exact w.trans_eq (sum_congr rfl fun _ _ ↦ sum_congr rfl fun _ _ ↦ by ring)

end Signed1184.Segment
#print axioms Signed1184.Segment.safe
#print axioms Signed1184.Segment.bound
#print axioms Signed1184.Segment.total_eq
#print axioms Signed1184.Segment.checked
#print axioms Signed1184.Segment.join
#print axioms Signed1184.Segment.finish
