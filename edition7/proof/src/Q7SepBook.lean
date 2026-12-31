import Q7SepHead
import Q7SepLedger
import Q7SBook

/-! The common bank is checked against all four exact integer channels.
Prices are attached to the same profile indices as the bank. -/
noncomputable section
namespace EdenQuad.GridFee
open EdenSeven
set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 40000000

theorem basisRead0 : basis0 = runtimeBanks 0 := by decide +kernel

theorem basisRead1 : basis1 = runtimeBanks 1 := by decide +kernel

theorem basisRead2 : basis2 = runtimeBanks 2 := by decide +kernel

theorem basisRead3 : basis3 = runtimeBanks 3 := by decide +kernel

theorem basisRead : Correct book.bank := by
  intro c
  exact Eq.trans (show book.bank c = runtimeBanks c from by
    fin_cases c
    · exact basisRead0
    · exact basisRead1
    · exact basisRead2
    · exact basisRead3) (runtime_ok _)
theorem feeAt00 : (fee00:ℤ) = sliceT initG 0 := by decide +kernel
theorem feeAt01 : (fee01:ℤ) = sliceT initG 1 := by decide +kernel
theorem feeAt02 : (fee02:ℤ) = sliceT initG 2 := by decide +kernel
theorem feeAt03 : (fee03:ℤ) = sliceT initG 3 := by decide +kernel
theorem feeAt04 : (fee04:ℤ) = sliceT initG 4 := by decide +kernel
theorem feeAt05 : (fee05:ℤ) = sliceT initG 5 := by decide +kernel
theorem feeAt06 : (fee06:ℤ) = sliceT initG 6 := by decide +kernel
theorem feeAt07 : (fee07:ℤ) = sliceT initG 7 := by decide +kernel
theorem feeAt08 : (fee08:ℤ) = sliceT initG 8 := by decide +kernel
theorem feeAt09 : (fee09:ℤ) = sliceT initG 9 := by decide +kernel
theorem feeAt10 : (fee10:ℤ) = sliceT initG 10 := by decide +kernel
theorem feeAt11 : (fee11:ℤ) = sliceT initG 11 := by decide +kernel
theorem feeAt12 : (fee12:ℤ) = sliceT initG 12 := by decide +kernel
theorem feeAt13 : (fee13:ℤ) = sliceT initG 13 := by decide +kernel
theorem feeAt14 : (fee14:ℤ) = sliceT initG 14 := by decide +kernel
theorem feeAt15 : (fee15:ℤ) = sliceT initG 15 := by decide +kernel
theorem feeAt16 : (fee16:ℤ) = sliceT initG 16 := by decide +kernel
theorem feeAt17 : (fee17:ℤ) = sliceT initG 17 := by decide +kernel
theorem feeAt18 : (fee18:ℤ) = sliceT initG 18 := by decide +kernel
theorem feeAt19 : (fee19:ℤ) = sliceT initG 19 := by decide +kernel
theorem feeAt20 : (fee20:ℤ) = sliceT initG 20 := by decide +kernel
theorem feeAt21 : (fee21:ℤ) = sliceT initG 21 := by decide +kernel
theorem feeAt22 : (fee22:ℤ) = sliceT initG 22 := by decide +kernel
theorem feeAt23 : (fee23:ℤ) = sliceT initG 23 := by decide +kernel
theorem feeAt24 : (fee24:ℤ) = sliceT initG 24 := by decide +kernel
theorem feeAt25 : (fee25:ℤ) = sliceT initG 25 := by decide +kernel

theorem feeRead : (feeBook:ℤ) = headWords initG := by
  unfold feeBook
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact feeAt00
  · exact feeAt01
  · exact feeAt02
  · exact feeAt03
  · exact feeAt04
  · exact feeAt05
  · exact feeAt06
  · exact feeAt07
  · exact feeAt08
  · exact feeAt09
  · exact feeAt10
  · exact feeAt11
  · exact feeAt12
  · exact feeAt13
  · exact feeAt14
  · exact feeAt15
  · exact feeAt16
  · exact feeAt17
  · exact feeAt18
  · exact feeAt19
  · exact feeAt20
  · exact feeAt21
  · exact feeAt22
  · exact feeAt23
  · exact feeAt24
  · exact feeAt25
theorem weightAt00 : (weight00:ℤ) = sliceT chargeH 0 := by decide +kernel
theorem weightAt01 : (weight01:ℤ) = sliceT chargeH 1 := by decide +kernel
theorem weightAt02 : (weight02:ℤ) = sliceT chargeH 2 := by decide +kernel
theorem weightAt03 : (weight03:ℤ) = sliceT chargeH 3 := by decide +kernel
theorem weightAt04 : (weight04:ℤ) = sliceT chargeH 4 := by decide +kernel
theorem weightAt05 : (weight05:ℤ) = sliceT chargeH 5 := by decide +kernel
theorem weightAt06 : (weight06:ℤ) = sliceT chargeH 6 := by decide +kernel
theorem weightAt07 : (weight07:ℤ) = sliceT chargeH 7 := by decide +kernel
theorem weightAt08 : (weight08:ℤ) = sliceT chargeH 8 := by decide +kernel
theorem weightAt09 : (weight09:ℤ) = sliceT chargeH 9 := by decide +kernel
theorem weightAt10 : (weight10:ℤ) = sliceT chargeH 10 := by decide +kernel
theorem weightAt11 : (weight11:ℤ) = sliceT chargeH 11 := by decide +kernel
theorem weightAt12 : (weight12:ℤ) = sliceT chargeH 12 := by decide +kernel
theorem weightAt13 : (weight13:ℤ) = sliceT chargeH 13 := by decide +kernel
theorem weightAt14 : (weight14:ℤ) = sliceT chargeH 14 := by decide +kernel
theorem weightAt15 : (weight15:ℤ) = sliceT chargeH 15 := by decide +kernel
theorem weightAt16 : (weight16:ℤ) = sliceT chargeH 16 := by decide +kernel
theorem weightAt17 : (weight17:ℤ) = sliceT chargeH 17 := by decide +kernel
theorem weightAt18 : (weight18:ℤ) = sliceT chargeH 18 := by decide +kernel
theorem weightAt19 : (weight19:ℤ) = sliceT chargeH 19 := by decide +kernel
theorem weightAt20 : (weight20:ℤ) = sliceT chargeH 20 := by decide +kernel
theorem weightAt21 : (weight21:ℤ) = sliceT chargeH 21 := by decide +kernel
theorem weightAt22 : (weight22:ℤ) = sliceT chargeH 22 := by decide +kernel
theorem weightAt23 : (weight23:ℤ) = sliceT chargeH 23 := by decide +kernel
theorem weightAt24 : (weight24:ℤ) = sliceT chargeH 24 := by decide +kernel
theorem weightAt25 : (weight25:ℤ) = sliceT chargeH 25 := by decide +kernel

theorem weightRead : (weightBook:ℤ) = headWords chargeH := by
  unfold weightBook
  refine fuse_head _ _ (by decide +kernel) ?_
  intro i
  fin_cases i
  · exact weightAt00
  · exact weightAt01
  · exact weightAt02
  · exact weightAt03
  · exact weightAt04
  · exact weightAt05
  · exact weightAt06
  · exact weightAt07
  · exact weightAt08
  · exact weightAt09
  · exact weightAt10
  · exact weightAt11
  · exact weightAt12
  · exact weightAt13
  · exact weightAt14
  · exact weightAt15
  · exact weightAt16
  · exact weightAt17
  · exact weightAt18
  · exact weightAt19
  · exact weightAt20
  · exact weightAt21
  · exact weightAt22
  · exact weightAt23
  · exact weightAt24
  · exact weightAt25

theorem book_proved : Ledger book where
  valid := basisRead
  credit := by
    change Matches (feeBook:ℤ) _ _
    rw [feeRead]
    exact head_spec initG fun t z ↦ ⟨(baseG_bound _ _).1,baseG_le _ _⟩
  level := by
    change Matches (weightBook:ℤ) _ _
    rw [weightRead]
    exact head_spec chargeH fun t z ↦ ⟨(rad_bound _).1,rad_le _⟩

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.basisRead
#print axioms EdenQuad.GridFee.feeRead
#print axioms EdenQuad.GridFee.weightRead
#print axioms EdenQuad.GridFee.book_proved
