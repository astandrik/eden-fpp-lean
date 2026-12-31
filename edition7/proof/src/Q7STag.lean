import Q7SSeal
namespace EdenSeven
set_option autoImplicit false

/-! Keep the large predicate behind a proposition while combining checked intervals. -/
structure LeftTag (p : Cut → Bool) (u : Tree) : Prop where
  valid : everyCut p u = true

structure RegionTag (u : Tree) (b : Chart) (d mask : Nat) (xs : List Atlas) (a n : Nat) : Prop where
  valid : region u b d mask xs a n = true

variable {u : Tree} {b : Chart} {d mask a n m : Nat} {xs : List Atlas}

theorem tagJoin (h : RegionTag u b d mask xs a n) (g : RegionTag u b d mask xs (a+n) m) :
    RegionTag u b d mask xs a (n+m) := ⟨regions h.valid g.valid⟩

theorem tagTree {f : Cut → Bool} {l r : Tree} {k : Nat}
    (a : LeftTag f l) (b : LeftTag f r) : LeftTag f (.branch l k r) :=
  ⟨pairTree a.valid b.valid⟩

theorem tagShift {f : Cut → Bool} {l : Tree} {k : Nat}
    (a : LeftTag f l) : LeftTag f (.shift k l) := ⟨shiftTree a.valid⟩

theorem tagFinish {pl pr ml mr : Nat} (len : xs.length = n)
    (q : guard u = true) (pay : under u b pr mr = true)
    (hn : LeftTag (leftPass b pl d ml) u) (hf : RegionTag u b d mr xs 0 n) :
    Complete u b d pl pr ml mr xs :=
  ⟨q,pay,hn.valid,region_full len hf.valid⟩
end EdenSeven
#print axioms EdenSeven.tagFinish
#print axioms EdenSeven.tagJoin
