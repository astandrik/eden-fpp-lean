import U7Controls

/-! Boundary cases in the encoding of an exterior side in Sections 13.2–13.3.
Each test uses the actual admissibility predicate on the four lag sets. -/
namespace Marked1329.WestGate.Saturation
open Signed1329 Controls
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 24000

theorem toward_dense {u : ℕ} {x : ℤ} {A B : Lags}
    (s : NoExit.side u 0 0 x A B) (k : ℤ) : ¬ A k := by
  intro hk
  obtain ⟨low,high,_⟩ := s.1 k hk
  have p : Arithmetic1329.occupied 0 (k+0) = true := by
    interval_cases k <;> decide +kernel
  exact dense_empty s.2.1 _ ((s.2.2.1 _ hk).2 p)

theorem same_height {u : ℕ} {x : ℤ} {A B : Lags}
    (s : NoExit.side 0 u 0 x A B) (k : ℤ) : ¬ B k := by
  intro hk
  obtain ⟨low,high,_⟩ := s.2.1 k hk
  have p : Arithmetic1329.occupied 0 (k + -0) = true := by
    interval_cases k <;> decide +kernel
  exact dense_empty s.1 _ ((s.2.2.2.1 _ hk).2 p)

theorem decoded :
    shape 13 = 0 ∧ height 13 = -43 ∧ gateX 13 = -15 ∧
    shape 37638 = 0 ∧ height 37638 = 0 ∧ gateX 37638 = -15 ∧
    shape 37659 = 7 ∧ height 37659 = 0 ∧ gateX 37659 = -15 ∧
    shape 38534 = 7 ∧ height 38534 = 1 ∧ gateX 38534 = -15 ∧
    shape 38463 = 0 ∧ threshold 38463 = 15 ∧ Signed1329.mark 38463 = 0 ∧
    shape 38484 = 4 ∧ threshold 38484 = -2 ∧ Signed1329.mark 38484 = 3 := by
  decide +kernel

theorem present : allowed 0 7 7 37638 13 := by
  intro A B C E a b _ l k
  change NoExit.side 7 0 0 (-15) A B at a
  change NoExit.side 7 0 (-43) (-15) C E at b
  refine ⟨toward_dense a k,dense_empty a.2.1 k,?_,dense_empty b.2.1 k⟩
  intro hk
  apply toward_dense a (k + -((0:ℕ):ℤ))
  exact (l k hk).2 (by simpa using (b.1 k hk).2.2.1)

theorem exposed : NoExit.side 7 0 (-43) (-15) onlyHead no := by
  refine ⟨?_,none_row _,?_,none_link _ _ _,fun _ p ↦ p.elim⟩
  · intro k hk
    change k=0 at hk
    subst k
    exact ⟨by decide,by decide,by decide +kernel,fun e ↦ False.elim
      (Bool.false_ne_true ((by decide +kernel : Arithmetic1329.occupied 7 (0-1) = false).symm.trans e)),
      fun e ↦ False.elim (Bool.false_ne_true
      ((by decide +kernel : Arithmetic1329.occupied 7 (0+1) = false).symm.trans e))⟩
  · intro k hk
    change k=0 at hk
    subst k
    exact ⟨by decide, fun e ↦ Bool.false_ne_true
      ((by decide +kernel : Arithmetic1329.occupied 0 (0 + -43) = false).symm.trans e)⟩

theorem missing_row : ¬ allowed 0 7 7 13 13 := by
  have lk : NoExit.link 0 7 onlyHead onlyHead := by
    intro k hk
    change k=0 at hk
    subst k
    exact ⟨by decide,fun _ ↦ rfl⟩
  intro h
  exact (h onlyHead no onlyHead no exposed exposed lk lk 0).1 rfl

theorem class218 : allowed 6 0 5 37659 37638 := by
  intro A B C E a b _ _ k
  change NoExit.side 0 7 0 (-15) A B at a
  change NoExit.side 5 0 0 (-15) C E at b
  exact ⟨dense_empty a.1 k,same_height a k,toward_dense b k,dense_empty b.2.1 k⟩

theorem wrong_second_filter : ¬ allowed 7 0 5 (37659+875) 37638 := by
  have lk : NoExit.side 0 7 1 (-15) no onlyHead :=
    head_side (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide) (by decide +kernel) (by decide)
  intro h
  exact (h no onlyHead no no lk (none_side _ _ _ _) (none_link _ _ _)
    (none_link _ _ _) 0).2.1 rfl

def unconvolved (i : ℤ) : ℤ := if i%3 = 0 then 10^16 else 0

theorem wrong_blank :
    let a := Arithmetic1329.site 0 unconvolved (-6) - Arithmetic1329.site 0 unconvolved (-9)
    a = 11914229756183960000000000000000 ∧ a ≠ rawJump := by
  decide +kernel

end Marked1329.WestGate.Saturation
#print axioms Marked1329.WestGate.Saturation.decoded
#print axioms Marked1329.WestGate.Saturation.present
#print axioms Marked1329.WestGate.Saturation.missing_row
#print axioms Marked1329.WestGate.Saturation.class218
#print axioms Marked1329.WestGate.Saturation.wrong_second_filter
#print axioms Marked1329.WestGate.Saturation.wrong_blank
