import GeoDistinct
import GeoLanes

namespace WideGeo
variable {n len seen : Nat} {groups : Nat → Nat}

private theorem scanned (ok : scanTargets n groups len seen = true) :
    ∀ j < len, (seen &&& fields n (groups j) 0 78) = 0 ∧
      ∀ l, j < l → l < len → (fields n (groups l) 0 78 &&& fields n (groups j) 0 78) = 0 := by
  induction len generalizing seen with
  | zero => intro j h; omega
  | succ k ih =>
    simp only [scanTargets,Bool.and_eq_true,beq_iff_eq] at ok
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with lt|rfl
    · obtain ⟨eq,r⟩ := ih ok.2 j lt
      rw [Nat.and_or_distrib_right,Nat.or_eq_zero_iff] at eq
      refine ⟨eq.1,fun l h hl ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hl with lt'|rfl
      · exact r l h lt'
      · exact eq.2
    · exact ⟨ok.1,fun l lo hi ↦ by omega⟩

theorem separate_ok (ok : separate n len groups = true) :
    ∀ i < n, ∀ j < len, ∀ l < len, target (item (groups j) i) ≠ 0 →
      target (item (groups j) i) = target (item (groups l) i) → j = l := by
  intro i hi
  have neq (j l : Nat) (h : j < l) (hl : l < len) :
      target (item (groups j) i) ≠ 0 →
      target (item (groups j) i) ≠ target (item (groups l) i) := by
    intro live eq
    have e := (scanned (seen := 0) (n:=n) (len:=len) (groups:=groups) ok j
      (h.trans hl)).2 l h hl
    have z := congrArg (fun x ↦ item x i) e
    unfold target at eq live
    rw [item_and,item_fields _ (by decide : 0+78 ≤ 640) hi,
      item_fields _ (by decide : 0+78 ≤ 640) hi,← eq,Nat.and_self,item_zero] at z
    exact live z
  intro j hj l hl live eq
  rcases Nat.lt_trichotomy j l with lo|same|gt
  · exact (neq j l lo hl live eq).elim
  · exact same
  · exact (neq l j gt hj (eq ▸ live) eq.symm).elim

end WideGeo
#check WideGeo.separate_ok
#print axioms WideGeo.separate_ok
