import PriceBridge

/-! Remove the zero prefix and replace the fixed scalar suffix by a shared sum.
    Every remaining level is in the transition interval [-14,8]. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option maxRecDepth 20000

def lower (N h : ℕ) := min N (3*(h-23))
def upper (N h : ℕ) := min N (3*h)
def window (N h : ℕ) (f : ℕ → ℤ) : ℤ :=
  subtotal (upper N h - lower N h) (fun j ↦ f (lower N h+j))

theorem subtotal_window (N h : ℕ) (f : ℕ → ℤ)
    (start : ∀ i<lower N h, f i = 0) :
    subtotal N f =
    window N h f + subtotal (N-upper N h) (fun i ↦ f (upper N h+i)) := by
  have lo : lower N h ≤ upper N h := by unfold lower upper; omega
  have hi : upper N h ≤ N := min_le_left _ _
  have left : (∑ i ∈ Finset.range (lower N h), f i) = 0 :=
    Finset.sum_eq_zero fun i hi ↦ start i (Finset.mem_range.mp hi)
  have split (a b : ℕ) (hab : a ≤ b) :
      (∑ i ∈ Finset.range b, f i) =
      (∑ i ∈ Finset.range a, f i) + ∑ i ∈ Finset.range (b-a), f (a+i) := by
    have e := Finset.sum_range_add f a (b-a)
    rw [Nat.add_sub_of_le hab] at e
    exact e
  unfold window
  simp only [subtotal_eq]
  rw [split _ _ hi,split _ _ lo,left,zero_add]

def weighted (p : ℕ → Triple) (w : ℕ → ℤ) (u i : ℕ) : ℤ :=
  if w i == 0 then 0 else w i * (p i).atC u

def tail (N h : ℕ) (p : ℕ → Triple) (u : ℕ) : ℤ :=
  scaleT * subtotal (N/3-h) (fun i ↦ (p (3*(h+i))).atC u)

theorem tail_eq (N h : ℕ) (hN : N%3=0) (p : ℕ → Triple) (b : CellWord)
    (mid : Bool) (u : ℕ) :
    subtotal (N-upper N h) (fun i ↦ weighted p (leftAt b mid h) u (upper N h+i)) =
    if mid then tail N h p u else 0 := by
  have atTop (i : ℕ) (hi : 3*h ≤ i) :
      leftAt b mid h i = top mid (i%3) := by
    rw [leftAt,if_neg (by omega),if_pos (by omega)]
  by_cases far : N ≤ 3*h
  · rw [upper,min_eq_left far,Nat.sub_self,subtotal]
    cases mid <;> simp [tail,show N/3-h=0 by omega,subtotal]
  have ht : upper N h = 3*h := min_eq_right (by omega)
  rw [ht,subtotal_eq,show N-3*h=3*(N/3-h) by omega, sum_three]
  have first (i : ℕ) : weighted p (leftAt b mid h) u (3*h+3*i) =
      (if mid then scaleT * (p (3*(h+i))).atC u else 0) := by
    rw [weighted,atTop _ (by omega),show (3*h+3*i)%3=0 by omega]
    cases mid <;> simp [top,scaleT,Nat.mul_add]
  have off (i j : ℕ) (hj : j=1 ∨ j=2) :
      weighted p (leftAt b mid h) u (3*h+(3*i+j))=0 := by
    rw [weighted,atTop _ (by omega),show (3*h+(3*i+j))%3=j by omega]
    rcases hj with rfl | rfl <;> simp [top]
  simp_rw [first,fun i ↦ off i 1 (Or.inl rfl),fun i ↦ off i 2 (Or.inr rfl)]
  cases mid <;> simp [tail,subtotal_eq,Finset.mul_sum]

def compact (N h : ℕ) (p : ℕ → Triple) (b : CellWord) (mid : Bool) : Triple :=
  let f (u : ℕ) := window N h (weighted p (leftAt b mid h) u) +
    if mid then tail N h p u else 0
  ⟨f 0,f 1,f 2⟩

theorem compact_eq (N h : ℕ) (hN : N%3=0) (p : ℕ → Triple)
    (b : CellWord) (mid : Bool) :
    compact N h p b mid = combine N p (leftAt b mid h) := by
  have coord (u : ℕ) : subtotal N (weighted p (leftAt b mid h) u) =
      window N h (weighted p (leftAt b mid h) u) + if mid then tail N h p u else 0 := by
    rw [← tail_eq N h hN p b mid u]
    refine subtotal_window N h _ fun i hi ↦ ?_
    unfold lower at hi
    have z : leftAt b mid h i = 0 := by rw [leftAt,if_pos (by omega)]
    rw [weighted,z]
    rfl
  unfold compact
  dsimp only
  rw [← coord 0,← coord 1,← coord 2]
  rfl

def errTerm (a : CellWord) (h : ℕ) (p : ℕ → Triple) (right : Triple) (i : ℕ) : ℤ :=
  let v := leftAt a false h i
  if v == 0 then 0 else v*absPacket 156 (convolution (p i) right)

theorem window_error (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) :
    window N h (errTerm a h p (make b true)) = evalError N (leftAt a false h) b p := by
  let f := errTerm a h p (make b true)
  have tail0 :
      subtotal (N-upper N h) (fun i ↦ f (upper N h+i)) = 0 := by
    rw [subtotal_eq]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    have hn := Finset.mem_range.mp hi
    unfold f errTerm
    have eq : leftAt a false h (upper N h+i) = 0 := by
      unfold upper at hn ⊢
      rw [leftAt,if_neg (by omega),if_pos (by omega)]
      rfl
    rw [eq]
    rfl
  change window N h f = subtotal N f
  have lo : ∀ i<lower N h, f i=0 := by
    intro i hi
    unfold f errTerm
    unfold lower at hi
    have z : leftAt a false h i = 0 := by rw [leftAt,if_pos (by omega)]
    rw [z]
    rfl
  rw [subtotal_window N h f lo,tail0,add_zero]

def compactValue (N h : ℕ) (a b : CellWord) (p : ℕ → Triple) : ℤ :=
  let z := compact N h p a true
  let u := rowAdd (rowAbs z) (compact N h (fun i ↦ rowAbs (p i)) a false)
  convolution z (make b true) + convolution u (make b false) +
    window N h (errTerm a h p (make b true))

theorem compactValue_eq (N h : ℕ) (hN : N%3=0)
    (a b : CellWord) (p : ℕ → Triple) :
    compactValue N h a b p =
    evaluate N (leftAt a true h) (leftAt a false h) b p := by
  unfold compactValue
  dsimp only
  rw [compact_eq _ _ hN,compact_eq _ _ hN,window_error]
  rfl

def quickJob (d : ℕ) (p : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  FittedInt.good 156
    (seriesRec 156 (allowance d mask) -
      compactValue (3*(133+d)) h (nodeWord01 a) (nodeWord01 b) p)

def quick (d : ℕ) (p : ℕ → Triple) : Job → Bool
  | (h,a,b,mask) => quickJob d p h a b mask

theorem quick_eq (d : ℕ) (p : ℕ → Triple) (row : Job) :
    quick d p row = rowCheck d p row := by
  rcases row with ⟨h,a,b,mask⟩
  rw [quick,quickJob,compactValue_eq _ _ (by omega)]
  rfl

def quickCheck (d : ℕ) (rows : List Triple) (plan : List Job) : Bool :=
  plan.all (quick d (fromRows rows))

theorem quickCheck_eq (d : ℕ) (rows : List Triple) (plan : List Job) :
    quickCheck d rows plan = sliceCheck d rows plan := by
  exact congrArg (fun f ↦ plan.all f) (funext (quick_eq d (fromRows rows)))

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.quickCheck_eq
