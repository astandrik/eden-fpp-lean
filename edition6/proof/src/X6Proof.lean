import X6Screen

/-! Compile a family of projected lower estimates to the finite sign contract.
The numerically supplied multipliers and their assignment are untrusted. -/
namespace Signed1184.Screen
open Finset Digits Poly Scan
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 25000
set_option exponentiation.threshold 20000000

structure Input where
  cells : ℕ → ℕ
  count : ℕ
  rays : ℕ → ℕ
  prices : ℕ → ℕ

namespace Input
def record (A : Input) (j i : ℕ) : ℤ := val 62 (A.cells j) i
def basis (A : Input) (k : ℕ) : Column := val 53 (A.rays k)
def due (A : Input) (k : ℕ) : Family := charge (A.prices k)
def deduct (A : Input) (j s t : ℕ) : ℤ :=
  ∑ k ∈ range A.count, A.basis k j * A.due k s t
def cost (A : Input) (j : ℕ) :=
  (List.range A.count).foldl (fun a k ↦
    let v := A.basis k j
    if v == 0 then a else a + v * (pay (A.prices k) : ℤ)) 0
def rowOK (A : Input) (E : Ink) (k : ℕ) : Bool := pass 0 (photo E 0 (A.basis k))
def empty (A : Input) (j : ℕ) : Bool :=
  A.cells j == 0 && (List.range A.count).all (fun k ↦ A.basis k j == 0)
def slotOK (A : Input) (E : Ink) (d j : ℕ) : Bool :=
  A.empty j || pass d (photo E d (A.record j) - A.cost j)
def rayOK (A : Input) (E : Ink) :=
  (List.range A.count).all (A.rowOK E)
def allOK (A : Input) (E : Ink) (d : ℕ) :=
  (List.range 159).all (A.slotOK E d)

theorem record_tiny (A : Input) (d j : ℕ) : Tiny d (A.record j) :=
  fun i _ ↦ val_bound _ _ i

theorem basis_tiny (A : Input) (k : ℕ) : Tiny 0 (A.basis k) :=
  fun _ _ ↦ (val_bound _ _ _).trans (by decide)

theorem discount_bound (A : Input) (hn : A.count ≤ 80)
    (j s t : ℕ) (hs : s < 148) (ht : t < 828) :
    |A.deduct j s t| ≤ 2^152 := by
  unfold deduct
  refine (abs_sum_le_sum_abs _ _).trans ?_
  calc
    _ ≤ ∑ _ ∈ range A.count, ((2:ℤ)^53 * 2^92) := by
      refine sum_le_sum fun k _ ↦ ?_
      rw [abs_mul]
      exact mul_le_mul (val_bound _ _ _) (charge_bound _ _ _ hs ht) (abs_nonneg _)
        (by positivity)
    _ ≤ _ := by rw [sum_const,card_range,nsmul_eq_mul]; omega

theorem cost_raw (A : Input) (j : ℕ) :
    A.cost j = ∑ k ∈ range A.count, A.basis k j * (pay (A.prices k) : ℤ) := by
  have le (a : ℤ) (k : ℕ) :
      (if A.basis k j == 0 then a else a + A.basis k j * (pay (A.prices k) : ℤ)) =
        a + A.basis k j * (pay (A.prices k) : ℤ) := by
    split
    · rename_i h
      rw [eq_of_beq h, zero_mul, add_zero]
    · rfl
  have he : (List.range A.count).toFinset = range A.count := by ext; simp
  unfold cost
  simp only [le]
  rw [← he,List.sum_toFinset _ List.nodup_range, List.sum_eq_foldl,List.foldl_map]

theorem cost_eq (A : Input) (j : ℕ) :
    A.cost j = plane 828 (A.deduct j) := by
  rw [cost_raw]
  simp only [pay_eq,plane,Series.grid,deduct,due,mul_sum,sum_mul]
  rw [sum_comm (s := range A.count) (t := range 828)]
  refine sum_congr rfl fun t _ ↦ ?_
  rw [sum_comm (s := range A.count) (t := range 148)]
  refine sum_congr rfl fun s _ ↦ sum_congr rfl fun k _ ↦ ?_
  ring

theorem price_window {E : Ink} (he : Valid 0 828 E) (d : ℕ) (hd : d ≤ 20)
    (A : Input) (hn : A.count ≤ 80) (j : ℕ) (ok : A.slotOK E d j = true)
    (t : ℕ) (ht : t < 828) (s : ℕ) (hs : s < 78+d) :
    A.deduct j (25+s) t ≤ adjusted d (A.record j) t s := by
  rw [slotOK,Bool.or_eq_true] at ok
  rcases ok with easy | tested
  · simp only [empty,Bool.and_eq_true,List.all_eq_true,List.mem_range,beq_iff_eq] at easy
    have e : A.deduct j (25+s) t = 0 :=
      sum_eq_zero fun k hk ↦ by rw [easy.2 k (mem_range.mp hk),zero_mul]
    rw [e]
    simp [record,adjusted,pad,Scan.pos,Scan.neg,val,easy.1]
  · apply sub_nonneg.mp
    have check : ∀ s < 148, ∀ t < 828,
        |pixel 0 d (A.record j) s t - A.deduct j s t| < 2^159 := by
      intro a ha b hb
      have p := pixel_bound (A.record_tiny d j) 0 a b
      have q := A.discount_bound hn j a b ha hb
      exact (abs_sub _ _).trans_lt (lt_of_le_of_lt (add_le_add p q) (by decide))
    have eq : photo E d (A.record j) - A.cost j =
        plane 828 (fun s t ↦ pixel 0 d (A.record j) s t - A.deduct j s t) := by
      rw [photo_eq he,cost_eq,plane_sub]
    have v := safe hd check eq tested t ht s hs
    rw [pixel_eq _ _ _ _ _ (by omega),zero_add] at v
    exact v

theorem supports {E : Ink} (he : Valid 0 828 E) (d : ℕ) (hd : d ≤ 20)
    (A : Input) (hn : A.count ≤ 80)
    (rays : ∀ s < A.count, A.rowOK E s = true)
    (cells : ∀ j < 159, A.slotOK E d j = true) :
    Ray.reduced d 0 (fun i j ↦ A.record j i) := by
  apply Ray.reverse
  refine Ray.projection 1 A.basis
    (fun r k ↦ unit * A.due k (25 + slide r) (code r)) (by decide)
    (fun k hk ↦ tested_vector he (rays k hk))
    (fun _ _ _ _ ↦ mul_nonneg unit_pos.le (charge_pos _ _ _)) ?_
  intro r hr i hi
  rw [one_mul]
  have price := A.price_window he d hd hn i (cells i hi) (code r) (code_lt r)
    (slide r) (slide_lt hr)
  have q := mul_le_mul_of_nonneg_left price unit_pos.le
  refine le_trans ?_ (q.trans (adjust_le d r (A.record i)))
  unfold deduct
  rw [mul_sum]
  exact sum_le_sum fun _ _ ↦ le_of_eq (by ring)

theorem accepted {E : Ink} (he : Valid 0 828 E) (d : ℕ) (hd : d ≤ 20)
    (A : Input) (hn : A.count ≤ 80) (rays : A.rayOK E = true)
    (cells : A.allOK E d = true) :
    Ray.reduced d 0 (fun i j ↦ A.record j i) := by
  simp only [rayOK,allOK,List.all_eq_true,List.mem_range] at rays cells
  exact A.supports he d hd hn rays cells

end Input
end Signed1184.Screen
#print axioms Signed1184.Screen.Input.discount_bound
#print axioms Signed1184.Screen.Input.cost_eq
#print axioms Signed1184.Screen.Input.price_window
#print axioms Signed1184.Screen.Input.supports
#print axioms Signed1184.Screen.Input.accepted
