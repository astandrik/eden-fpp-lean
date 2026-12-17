import NextSparseDefs

/-! Restore the exact signed passing predicate through NextMixed. The selected
    rows form a set of distinct indices, not a list with multiplicities. -/
namespace EdenPrice.Lanes.NextSparse
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 40000

def mark : List Nat → Nat
  | [] => 0
  | i :: rest => 2^i ||| mark rest

theorem unit_bit (t i : Nat) :
    (2^t : Nat).testBit i = true ↔ i=t := by
  have h : (0:Nat) < 2^t := by positivity
  rw [show (2:Nat)^t = 2^t * 1 + 0 by simp, Nat.testBit_two_pow_mul_add _ h]
  by_cases hi : i<t
  · rw [if_pos hi]
    simp [show i≠t by omega]
  rw [if_neg hi]
  by_cases he : i=t
  · subst i; simp
  have h1 : (1:Nat).testBit (i-t) = false := Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
  rw [h1]
  simp [he]

theorem mark_spec (xs : List Nat) (i : Nat) :
    (mark xs).testBit i = true ↔ i ∈ xs := by
  induction xs with
  | nil => simp [mark]
  | cons t ts ih =>
    rw [mark, Nat.testBit_or, Bool.or_eq_true, unit_bit, ih, List.mem_cons]

theorem ordered (xs : List Nat) (lo hi : Nat) (ok : sortedRange lo hi xs = true) :
    (∀ i ∈ xs, lo ≤ i ∧ i < hi) ∧
      xs.Pairwise (fun i j => i < j) ∧ xs.Nodup := by
  induction xs generalizing lo with
  | nil => simp
  | cons t ts ih =>
    simp only [sortedRange, Bool.and_eq_true, decide_eq_true_eq] at ok
    have step : (lo ≤ t ∧ t < hi) ∧ sortedRange (t+1) hi ts = true := by
      grind
    obtain ⟨⟨left,right⟩,rest⟩ := step
    obtain ⟨bounds,pairs,unique⟩ := ih (t+1) rest
    have small (j : Nat) (hj : j ∈ ts) : t < j := (bounds j hj).1
    have fresh : t ∉ ts := fun h => (Nat.lt_irrefl t) (small t h)
    refine ⟨?_,List.pairwise_cons.mpr ⟨small,pairs⟩,List.nodup_cons.mpr ⟨fresh,unique⟩⟩
    intro j hj
    rcases List.mem_cons.mp hj with eq|mem
    · subst j; exact ⟨left,right⟩
    have z := bounds j mem
    omega

theorem gather_eq (N h : Nat) (xs : List Nat) (ok : legal N h xs = true)
    (f : Nat → Int) :
    gather f xs = subtotal N (fun i => if (mark xs).testBit i then f i else 0) := by
  obtain ⟨bounds,_,unique⟩ := ordered xs (lower N h) (upper N h) ok
  have asList (v : List Nat) : gather f v = (v.map f).sum := by
    induction v with
    | nil => rfl
    | cons i is' ih => simp only [gather, List.map_cons, List.sum_cons, ih]
  have same : xs.toFinset =
      (Finset.range N).filter (fun i => (mark xs).testBit i = true) := by
    ext i
    rw [List.mem_toFinset, Finset.mem_filter, Finset.mem_range, mark_spec]
    constructor
    · intro mem
      exact ⟨lt_of_lt_of_le (bounds i mem).2 (min_le_left _ _), mem⟩
    · exact fun q => q.2
  rw [asList xs, ← List.sum_toFinset f unique, same, Finset.sum_filter, subtotal_eq]

theorem tight_eq (N h : Nat) (a b : CellWord) (p : Nat → Triple)
    (xs : List Nat) (ok : legal N h xs = true) :
    tight xs h a b p = NextMixed.tight N h a b p (mark xs) := by
  let g := fun i => if (mark xs).testBit i then errTerm a h p (make b true) i else 0
  have zero : ∀ i, leftAt a false h i = 0 → g i = 0 := by
    intro i hi
    simp [g, errTerm, hi]
  have ea := (HourPrice.descend_eq (lower N h) (upper N h) g).trans
    (NextMixed.short_sum N h a g zero)
  exact (gather_eq N h xs ok (errTerm a h p (make b true))).trans ea.symm

theorem weighted_mul (p : Nat → Triple) (w : Nat → Int) (u i : Nat) :
    weighted p w u i = w i * (p i).atC u := by
  by_cases hz : w i = 0
  · simp [weighted, hz]
  · rw [weighted,if_neg (by simpa only [beq_iff_eq] using hz)]

theorem remaining_axis (N h : Nat) (a : CellWord) (p : Nat → Triple)
    (xs : List Nat) (ok : legal N h xs = true) (u : Nat) :
    subtotal N (weighted p (leftAt a false h) u) -
      gather (fun i => leftAt a false h i * (p i).atC u) xs =
      subtotal N (weighted p (NextMixed.loose (mark xs) a h) u) := by
  rw [gather_eq N h xs ok]
  simp only [subtotal_eq, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [weighted_mul, weighted_mul]
  cases hx : (mark xs).testBit i <;> simp [NextMixed.loose,hx]

private theorem triple_eq {x y z x' y' z' : Int}
    (a : x=x') (b : y=y') (c : z=z') :
    Triple.mk x y z = Triple.mk x' y' z' := by rw [a,b,c]

theorem rest_eq (N h : Nat) (hN : N%3=0) (a : CellWord) (p : Nat → Triple)
    (xs : List Nat) (ok : legal N h xs = true) :
    rowSub (compact N h p a false) (chosen xs h a p) =
      NextMixed.rest N h a (mark xs) p := by
  rw [compact_eq N h hN, NextMixed.rest_eq]
  exact triple_eq (remaining_axis N h a p xs ok 0)
    (remaining_axis N h a p xs ok 1) (remaining_axis N h a p xs ok 2)

theorem plusCost_eq (N h : Nat) (hN : N%3=0) (a b : CellWord)
    (p : Nat → Triple) (xs : List Nat) (ok : legal N h xs = true) :
    plusCost xs N h a b p = NextMixed.plusCost (mark xs) N h a b p := by
  simp only [plusCost, NextMixed.plusCost, rest_eq N h hN a (fun i => rowAbs (p i)) xs ok,
    tight_eq N h a b p xs ok]

theorem one_imp (xs : List Nat) (d : Nat) (p : Nat → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (h a b mask : Nat)
    (ok : one xs d p h a b mask = true) : quickJob d p h a b mask = true := by
  rw [one, Bool.and_eq_true] at ok
  refine NextMixed.one_imp (mark xs) d p hd hp h a b mask ?_
  rw [NextMixed.one, ← plusCost_eq (3*(133+d)) h (by omega) (nodeWord01 a) (nodeWord01 b) p xs ok.1]
  exact ok.2

theorem spread_imp (xs : List Nat) (d : Nat) (p z : Nat → Triple) (hd : d ≤ 16)
    (hp : ∀ i<3*(133+d), Valid (p i)) (hz : ∀ i<3*(133+d), Valid (z i))
    (h a b mask : Nat) (ok : spreadOne xs d p z h a b mask = true) :
    spreadQuickOne d p z h a b mask = true := by
  simp only [spreadOne, Bool.and_eq_true] at ok
  refine NextMixed.spread_imp (mark xs) d p z hd hp hz h a b mask ?_
  simp only [NextMixed.spreadOne,
    ← plusCost_eq (3*(133+d)) h (by omega) (nodeWord01 a) (nodeWord01 b) p xs ok.1]
  exact ok.2

#print axioms mark_spec
#print axioms ordered
#print axioms gather_eq
#print axioms rest_eq
#print axioms plusCost_eq
#print axioms one_imp
#print axioms spread_imp

end EdenPrice.Lanes.NextSparse
