import Q7SChecks

/-! Split the exact calculation at any even number of columns.
The final node refers to the original list, including its length. -/
namespace EdenSeven
set_option autoImplicit false
set_option maxRecDepth 9000
set_option maxHeartbeats 4500000
variable {u : Tree} {b : Chart} {d mask a n m : Nat} {xs : List Atlas}

def region (u : Tree) (b : Chart) (d mask : Nat) (xs : List Atlas) (a n : Nat) :=
  twin u b d mask a ((xs.drop a).take n)

theorem twin_join {u : Tree} {b : Chart} {d mask a : Nat} {xs ys : List Atlas}
    (h : twin u b d mask a xs = true)
    (g : twin u b d mask (a+xs.length) ys = true) :
    twin u b d mask a (xs++ys) = true := by
  cases xs with
  | nil => exact g
  | cons x r =>
    cases r with
    | nil => simp [twin] at h
    | cons y r =>
      rw [twin,Bool.and_eq_true] at h
      rw [List.cons_append,List.cons_append,twin,Bool.and_eq_true]
      refine ⟨h.1,twin_join h.2 ?_⟩
      rw [List.length_cons,List.length_cons,show a+(r.length+1+1) = a+2+r.length by omega] at g
      exact g
termination_by xs.length

theorem regions (h : region u b d mask xs a n = true)
    (g : region u b d mask xs (a+n) m = true) :
    region u b d mask xs a (n+m) = true := by
  unfold region at *
  by_cases he : a+n ≤ xs.length
  · rw [List.take_add,List.drop_drop]
    refine twin_join h ?_
    rw [List.length_take,List.length_drop,Nat.min_eq_left (by omega)]
    exact g
  rw [List.take_of_length_le (by rw [List.length_drop];omega)] at h
  rw [List.take_of_length_le (by rw [List.length_drop];omega)]
  exact h

theorem region_full (len : xs.length = n) (pass : region u b d mask xs 0 n = true) :
    twin u b d mask 0 xs = true := by
  simpa only [region,List.drop_zero,← len,List.take_length] using pass

theorem pairTree {f : Cut → Bool} {l r : Tree} {k : Nat}
    (a : everyCut f l = true) (b : everyCut f r = true) :
    everyCut f (.branch l k r) = true := Bool.and_eq_true_iff.mpr ⟨a,b⟩

theorem shiftTree {f : Cut → Bool} {l : Tree} {k : Nat}
    (a : everyCut f l = true) :
    everyCut f (.shift k l) = true := a

structure Complete (u : Tree) (b : Chart) (d pl pr ml mr : Nat) (xs : List Atlas) : Prop where
  safe : guard u = true
  payments : under u b pr mr = true
  near : everyCut (leftPass b pl d ml) u = true
  far : twin u b d mr 0 xs = true

end EdenSeven
#print axioms EdenSeven.twin_join
#print axioms EdenSeven.regions
#print axioms EdenSeven.region_full
#print axioms EdenSeven.pairTree
