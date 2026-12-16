import PriceSpread
import PriceWindow

/-! The same 23-level local window suffices for the spread term. -/
namespace EdenPrice.Lanes
set_option autoImplicit false
set_option maxHeartbeats 1200000
set_option maxRecDepth 20000

def compactDelta (N h : ℕ) (p : ℕ → Triple) (a : CellWord) : Triple :=
  let coeff := weight (leftAt a true h) (leftAt a false h)
  let f (u : ℕ) := window N h (weighted p coeff u) + tail N h p u
  ⟨f 0,f 1,f 2⟩

theorem compactDelta_eq (N h : ℕ) (hN : N%3=0) (p : ℕ → Triple) (a : CellWord) :
    compactDelta N h p a =
    combine N p (weight (leftAt a true h) (leftAt a false h)) := by
  let f := weight (leftAt a true h) (leftAt a false h)
  have above (i : ℕ) (hi : 3*h ≤ i) : f i = leftAt a true h i := by
    have atTop (b : Bool) : leftAt a b h i = top b (i%3) := by
      rw [leftAt,if_neg (by omega),if_pos (by omega)]
    unfold f weight
    rw [atTop,atTop]
    unfold top
    by_cases he : i%3=0 <;> simp [he,scaleT]
  have coord (u : ℕ) : subtotal N (weighted p f u) =
      window N h (weighted p f u) + tail N h p u := by
    have zero : ∀ i < lower N h, weighted p f u i = 0 := by
      intro i hi
      unfold lower at hi
      have low (b : Bool) : leftAt a b h i = 0 := by
        rw [leftAt,if_pos (by omega)]
      rw [weighted,show f i=0 by simp only [f,weight,low,abs_zero,add_zero]]
      rfl
    rw [subtotal_window N h _ zero]
    refine congrArg (fun z ↦ window N h (weighted p f u)+z) ?_
    have ht := tail_eq N h hN p a true u
    rw [if_pos rfl] at ht
    rw [← ht,subtotal_eq,subtotal_eq]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    have h' := Finset.mem_range.mp hi
    have htop : 3*h ≤ upper N h+i := by unfold upper at h' ⊢; omega

    unfold weighted
    rw [above _ htop]
  change Triple.mk (window N h (weighted p f 0) + _)
    (window N h (weighted p f 1) + _) (window N h (weighted p f 2) + _) = _
  rw [← coord 0,← coord 1,← coord 2]
  rfl

def spreadQuickOne (d : ℕ) (p z : ℕ → Triple) (h a b mask : ℕ) : Bool :=
  let n := 3*(133+d)
  let center := compactValue n h (nodeWord01 a) (nodeWord01 b) p
  let spread := compactDelta n h z (nodeWord01 a)
  let e := convolution spread (unsignedRight (nodeWord01 b)) +
    convolution spread (make (nodeWord01 b) false)
  FittedInt.good 156 (seriesRec 156 (fun k ↦ 2*allowance d mask k) - (center+e))

def spreadQuick (d : ℕ) (p z : ℕ → Triple) : Job → Bool
  | (h,a,b,mask) => spreadQuickOne d p z h a b mask

theorem spreadQuick_eq (d : ℕ) (p z : ℕ → Triple) (j : Job) :
    spreadQuick d p z j = rowSpread d p z j := by
  rcases j with ⟨h,a,b,mask⟩
  rw [spreadQuick,spreadQuickOne]

  rw [compactValue_eq _ _ (by omega),compactDelta_eq _ _ (by omega)]
  rfl

def spreadQuickCheck (d : ℕ) (center delta : List Triple) (plan : List Job) : Bool :=
  plan.all (spreadQuick d (fromRows center) (fromRows delta))

theorem spreadQuickCheck_eq (d : ℕ) (center delta : List Triple) (plan : List Job) :
    spreadQuickCheck d center delta plan = spreadCheck d center delta plan := by
  exact congrArg (fun f ↦ plan.all f)
    (funext (spreadQuick_eq d (fromRows center) (fromRows delta)))

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.spreadQuickCheck_eq
