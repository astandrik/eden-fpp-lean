import X7Allowed

/- Seven actual tests from the current-size problem. The equalities below
unfold Signed1329.allowed on the original codes before a height shift. -/
namespace GateProof7
open Signed1329 Arithmetic1329
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 30000

private theorem third {m : ℕ} {A : Lags} (h : NoExit.row m A) : ¬ A 3 := by
  intro f
  exact (by decide : ¬ ((3:ℤ)<3)) (h 3 f).2.1

private theorem emptyRow {m : ℕ} {A : Lags} (h : NoExit.row m A)
    (a : ¬ A 0) (b : ¬ A 1) (c : ¬ A 2) (k : ℤ) : ¬ A k := by
  intro f
  have t := h k f
  rcases (show k=0 ∨ k=1 ∨ k=2 by omega) with rfl|rfl|rfl
  · exact a f
  · exact b f
  · exact c f

theorem pass0 : allowed 4 5 8 32541 37193 := by
  change NoExit.window 4 5 8 7 0 (-6) (-11) (-1) (-2)
  intro A B C E ab cd ac ca k
  have no00 : ¬ A 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (4) < 4)) (ac 0 f).1
  have no01 : ¬ A 1 := fun f => (by decide +kernel : ¬(occupied 5 1 = true)) (ab.1 1 f).2.2.1
  have no02 : ¬ A 2 := fun f => (by decide +kernel : ¬((2:ℤ) + (4) < 4)) (ac 2 f).1
  have no10 : ¬ B 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (6) < 4)) (ab.2.2.2.1 0 f).1
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(occupied 7 1 = true)) (ab.2.1 1 f).2.2.1
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(occupied 7 2 = true)) (ab.2.1 2 f).2.2.1
  have no22 : ¬ C 2 := fun f => (third cd.1) ((cd.1 2 f).2.2.2.2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no22 ((cd.1 1 f).2.2.2.2 (by decide +kernel))
  have no20 : ¬ C 0 := fun f => no21 ((cd.1 0 f).2.2.2.2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-2:ℤ)+3)) (cd.2.2.2.2 0 f)
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-2:ℤ)+3)) (cd.2.2.2.2 1 f)
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-2:ℤ)+3)) (cd.2.2.2.2 2 f)
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass1 : allowed 12 10 6 35317 39385 := by
  change NoExit.window 12 10 6 2 10 (-3) (-6) 1 (-2)
  intro A B C E ab cd ac ca k
  have no00 : ¬ A 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (12) < 4)) (ac 0 f).1
  have no01 : ¬ A 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (12) < 4)) (ac 1 f).1
  have no02 : ¬ A 2 := fun f => (by decide +kernel : ¬(occupied 10 2 = true)) (ab.1 2 f).2.2.1
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (3) < 4)) (ab.2.2.2.1 1 f).1
  have no10 : ¬ B 0 := fun f => no11 ((ab.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(occupied 2 2 = true)) (ab.2.1 2 f).2.2.1
  have no22 : ¬ C 2 := fun f => (by decide +kernel : ¬(occupied 6 2 = true)) (cd.1 2 f).2.2.1
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-2:ℤ)+3)) (cd.2.2.2.2 0 f)
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-2:ℤ)+3)) (cd.2.2.2.2 1 f)
  have no20 : ¬ C 0 := fun f => no31 ((cd.2.2.1 0 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no20 ((cd.1 1 f).2.2.2.1 (by decide +kernel))
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(occupied 10 2 = true)) (cd.2.1 2 f).2.2.1
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass2 : allowed 0 0 0 38059 38059 := by
  change NoExit.window 0 0 0 8 8 0 (-3) 0 (-3)
  intro A B C E ab cd ac ca k
  have no02 : ¬ A 2 := fun f => (third ab.1) ((ab.1 2 f).2.2.2.2 (by decide +kernel))
  have no01 : ¬ A 1 := fun f => no02 ((ab.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no01 ((ab.1 0 f).2.2.2.2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 0 f)
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 1 f)
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 2 f)
  have no20 : ¬ C 0 := fun f => no00 ((ca 0 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no01 ((ca 1 f).2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => no02 ((ca 2 f).2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 0 f)
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 1 f)
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 2 f)
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass3 : allowed 6 9 8 34553 41988 := by
  change NoExit.window 6 9 8 6 5 (-4) (-3) 4 (-3)
  intro A B C E ab cd ac ca k
  have no00 : ¬ A 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (6) < 4)) (ac 0 f).1
  have no01 : ¬ A 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (6) < 4)) (ac 1 f).1
  have no02 : ¬ A 2 := fun f => (by decide +kernel : ¬((2:ℤ) + (6) < 4)) (ac 2 f).1
  have no10 : ¬ B 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 0 f)
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 1 f)
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(occupied 6 2 = true)) (ab.2.1 2 f).2.2.1
  have no20 : ¬ C 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (4) < 4)) (cd.2.2.1 0 f).1
  have no21 : ¬ C 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (4) < 4)) (cd.2.2.1 1 f).1
  have no22 : ¬ C 2 := fun f => (by decide +kernel : ¬((2:ℤ) + (4) < 4)) (cd.2.2.1 2 f).1
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 0 f)
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(occupied 5 1 = true)) (cd.2.1 1 f).2.2.1
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (-3:ℤ)+3)) (cd.2.2.2.2 2 f)
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass4 : allowed 14 2 0 66498 45508 := by
  change NoExit.window 14 2 0 7 10 32 (-3) 8 (-4)
  intro A B C E ab cd ac ca k
  have no00 : ¬ A 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (32) < 4)) (ab.2.2.1 0 f).1
  have no01 : ¬ A 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (32) < 4)) (ab.2.2.1 1 f).1
  have no02 : ¬ A 2 := fun f => (by decide +kernel : ¬(occupied 2 2 = true)) (ab.1 2 f).2.2.1
  have no10 : ¬ B 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (-3:ℤ)+3)) (ab.2.2.2.2 0 f)
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(occupied 7 1 = true)) (ab.2.1 1 f).2.2.1
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(occupied 7 2 = true)) (ab.2.1 2 f).2.2.1
  have no20 : ¬ C 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (8) < 4)) (cd.2.2.1 0 f).1
  have no21 : ¬ C 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (8) < 4)) (cd.2.2.1 1 f).1
  have no22 : ¬ C 2 := fun f => (by decide +kernel : ¬((2:ℤ) + (8) < 4)) (cd.2.2.1 2 f).1
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬(-(1 : ℤ) > (-4:ℤ)+3)) (cd.2.2.2.2 1 f)
  have no30 : ¬ E 0 := fun f => no31 ((cd.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(occupied 10 2 = true)) (cd.2.1 2 f).2.2.1
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass5 : allowed 1 8 8 38639 33413 := by
  change NoExit.window 1 8 8 9 6 1 (-12) (-5) (-11)
  intro A B C E ab cd ac ca k
  have no02 : ¬ A 2 := fun f => (third cd.1) ((ac 2 f).2 (by decide +kernel))
  have no01 : ¬ A 1 := fun f => no02 ((ab.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no01 ((ab.1 0 f).2.2.2.2 (by decide +kernel))
  have no11 : ¬ B 1 := fun f => no00 ((ab.2.2.2.1 1 f).2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => no11 ((ab.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no12 : ¬ B 2 := fun f => no01 ((ab.2.2.2.1 2 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no00 ((ca 1 f).2 (by decide +kernel))
  have no20 : ¬ C 0 := fun f => no21 ((cd.1 0 f).2.2.2.2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => no01 ((ca 2 f).2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => (by decide +kernel : ¬((0:ℤ) + (5) < 4)) (cd.2.2.2.1 0 f).1
  have no31 : ¬ E 1 := fun f => (by decide +kernel : ¬((1:ℤ) + (5) < 4)) (cd.2.2.2.1 1 f).1
  have no32 : ¬ E 2 := fun f => (by decide +kernel : ¬(occupied 6 2 = true)) (cd.2.1 2 f).2.2.1
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem pass6 : allowed 0 8 8 35754 38801 := by
  change NoExit.window 0 8 8 5 8 (-3) 7 1 (-7)
  intro A B C E ab cd ac ca k
  have no02 : ¬ A 2 := fun f => (third ab.1) ((ab.1 2 f).2.2.2.2 (by decide +kernel))
  have no01 : ¬ A 1 := fun f => no02 ((ab.1 1 f).2.2.2.2 (by decide +kernel))
  have no00 : ¬ A 0 := fun f => no01 ((ab.1 0 f).2.2.2.2 (by decide +kernel))
  have no10 : ¬ B 0 := fun f => (by decide +kernel : ¬(-(0 : ℤ) > (7:ℤ)+3)) (ab.2.2.2.2 0 f)
  have no11 : ¬ B 1 := fun f => (by decide +kernel : ¬(occupied 5 1 = true)) (ab.2.1 1 f).2.2.1
  have no12 : ¬ B 2 := fun f => (by decide +kernel : ¬(-(2 : ℤ) > (7:ℤ)+3)) (ab.2.2.2.2 2 f)
  have no20 : ¬ C 0 := fun f => no00 ((ca 0 f).2 (by decide +kernel))
  have no21 : ¬ C 1 := fun f => no01 ((ca 1 f).2 (by decide +kernel))
  have no22 : ¬ C 2 := fun f => (third cd.2.1) ((cd.2.2.1 2 f).2 (by decide +kernel))
  have no31 : ¬ E 1 := fun f => no20 ((cd.2.2.2.1 1 f).2 (by decide +kernel))
  have no30 : ¬ E 0 := fun f => no31 ((cd.2.1 0 f).2.2.2.2 (by decide +kernel))
  have no32 : ¬ E 2 := fun f => no21 ((cd.2.2.2.1 2 f).2 (by decide +kernel))
  exact ⟨emptyRow ab.1 no00 no01 no02 k,
    emptyRow ab.2.1 no10 no11 no12 k,
    emptyRow cd.1 no20 no21 no22 k,
    emptyRow cd.2.1 no30 no31 no32 k⟩

theorem fail0 : ¬ allowed 12 10 6 35317 38807 := by
  change ¬ NoExit.window 12 10 6 2 10 (-3) (-6) 1 (-7)
  intro win
  have ab : NoExit.side 10 2 (-3) (-6) (fun _ => False) (fun _ => False) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
  have ce : NoExit.side 6 10 (1) (-7) (fun k => k=0 ∨ k=1) (fun k => k=0 ∨ k=1) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
  have ac : NoExit.link (12) 6 (fun _ => False) (fun k => k=0 ∨ k=1) := by intro k bad; exact False.elim bad
  have ca : NoExit.link (-12) 10 (fun k => k=0 ∨ k=1) (fun _ => False) := by
    intro k z
    change k=0 ∨ k=1 at z
    rcases z with rfl|rfl <;> decide +kernel
  have all := win (fun _ => False) (fun _ => False) (fun k => k=0 ∨ k=1) (fun k => k=0 ∨ k=1) ab ce ac ca 0
  exact all.2.2.1 (by decide +kernel)

theorem fail1 : ¬ allowed 12 10 6 35317 38808 := fail0

theorem fail2 : ¬ allowed 12 10 6 35317 38809 := fail0

theorem fail3 : ¬ allowed 6 9 8 34553 41384 := by
  change ¬ NoExit.window 6 9 8 6 5 (-4) (-3) 4 (-8)
  intro win
  have ab : NoExit.side 9 6 (-4) (-3) (fun _ => False) (fun _ => False) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
  have ce : NoExit.side 8 5 (4) (-8) (fun _ => False) (fun k => k=0 ∨ k=2) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 ∨ k=2 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 ∨ k=2 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=2 at z
      rcases z with rfl|rfl <;> decide +kernel
  have ac : NoExit.link (6) 8 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have ca : NoExit.link (-6) 9 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have all := win (fun _ => False) (fun _ => False) (fun _ => False) (fun k => k=0 ∨ k=2) ab ce ac ca 0
  exact all.2.2.2 (by decide +kernel)

theorem fail4 : ¬ allowed 6 9 8 34553 41385 := fail3

theorem fail5 : ¬ allowed 6 9 8 34553 41386 := fail3

theorem fail6 : ¬ allowed 14 2 0 65890 45508 := by
  change ¬ NoExit.window 14 2 0 7 10 32 (-8) 8 (-4)
  intro win
  have ab : NoExit.side 2 7 (32) (-8) (fun _ => False) (fun k => k=0) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 at z
      rcases z with rfl; decide +kernel
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 at z
      rcases z with rfl; decide +kernel
    · intro k z
      change k=0 at z
      rcases z with rfl; decide +kernel
  have ce : NoExit.side 0 10 (8) (-4) (fun _ => False) (fun _ => False) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
  have ac : NoExit.link (14) 0 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have ca : NoExit.link (-14) 2 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have all := win (fun _ => False) (fun k => k=0) (fun _ => False) (fun _ => False) ab ce ac ca 0
  exact all.2.1 (by decide +kernel)

theorem fail7 : ¬ allowed 14 2 0 65891 45508 := fail6

theorem fail8 : ¬ allowed 14 2 0 65892 45508 := fail6

theorem fail9 : ¬ allowed 14 2 0 66498 44866 := by
  change ¬ NoExit.window 14 2 0 7 10 32 (-3) 8 (-9)
  intro win
  have ab : NoExit.side 2 7 (32) (-3) (fun _ => False) (fun _ => False) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
    · intro k bad; exact False.elim bad
  have ce : NoExit.side 0 10 (8) (-9) (fun _ => False) (fun k => k=0 ∨ k=1) := by
    refine ⟨?_,?_,?_,?_,?_⟩
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k bad; exact False.elim bad
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
    · intro k z
      change k=0 ∨ k=1 at z
      rcases z with rfl|rfl <;> decide +kernel
  have ac : NoExit.link (14) 0 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have ca : NoExit.link (-14) 2 (fun _ => False) (fun _ => False) := by intro k bad; exact False.elim bad
  have all := win (fun _ => False) (fun _ => False) (fun _ => False) (fun k => k=0 ∨ k=1) ab ce ac ca 0
  exact all.2.2.2 (by decide +kernel)

theorem fail10 : ¬ allowed 14 2 0 66498 44867 := fail9

theorem fail11 : ¬ allowed 14 2 0 66498 44868 := fail9

theorem geometric_tests :
    allowed 4 5 8 32541 37193 ∧
    allowed 12 10 6 35317 39385 ∧
    allowed 0 0 0 38059 38059 ∧
    allowed 6 9 8 34553 41988 ∧
    allowed 14 2 0 66498 45508 ∧
    allowed 1 8 8 38639 33413 ∧
    allowed 0 8 8 35754 38801 ∧
    (¬ allowed 12 10 6 35317 38807) ∧
    (¬ allowed 12 10 6 35317 38808) ∧
    (¬ allowed 12 10 6 35317 38809) ∧
    (¬ allowed 6 9 8 34553 41384) ∧
    (¬ allowed 6 9 8 34553 41385) ∧
    (¬ allowed 6 9 8 34553 41386) ∧
    (¬ allowed 14 2 0 65890 45508) ∧
    (¬ allowed 14 2 0 65891 45508) ∧
    (¬ allowed 14 2 0 65892 45508) ∧
    (¬ allowed 14 2 0 66498 44866) ∧
    (¬ allowed 14 2 0 66498 44867) ∧
    (¬ allowed 14 2 0 66498 44868) :=
  ⟨pass0, pass1, pass2, pass3, pass4, pass5, pass6, fail0, fail1, fail2, fail3, fail4, fail5, fail6, fail7, fail8, fail9, fail10, fail11⟩

#check geometric_tests
#print axioms pass0
#print axioms pass1
#print axioms pass2
#print axioms pass3
#print axioms pass4
#print axioms pass5
#print axioms pass6
#print axioms fail0
#print axioms fail1
#print axioms fail2
#print axioms fail3
#print axioms fail4
#print axioms fail5
#print axioms fail6
#print axioms fail7
#print axioms fail8
#print axioms fail9
#print axioms fail10
#print axioms fail11
#print axioms geometric_tests
end GateProof7
