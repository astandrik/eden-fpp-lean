import LowWire
import BaseSound

/-! No assumption about an offline table generator is needed. All auxiliary prices are
checked over the whole support before being used in a shifted row. -/
namespace EdenLowWire
open EdenBaseFast
open EdenLower (Word Good atRim rev lastGap)
open EdenLower.IntScan (good_high valid_iff minZ tailZ thresholdZ)
open EdenLower.IntScan.Blocks (addrMSB tableMSB cachedCost advance gaps sameTests cachedWord)

set_option maxHeartbeats 1500000
variable {k n : ℕ} {x : Word k}

theorem correct_rate : RateOK 13728496 := by intro g f R j w; rfl

theorem limits (k : ℕ) (hk : k < 5) : bottom k = minZ k ∧ tipLimit k = tailZ k ∧
    floorLimit k = thresholdZ k ∧ limit k = lastGap k := by
  interval_cases k <;> decide +kernel

theorem at_address (hk : k < 5) (hx : ∀ i, x i ≤ EdenLower.cut k) :
    valid k (addrMSB x) = EdenLower.IntScan.valid x := by
  rw [valid_ok hk (by rw [count_ok]; exact EdenLower.IntScan.Blocks.addrMSB_lt hx),
    EdenLower.IntScan.Blocks.wordMSB_addrMSB hx]

theorem rim_eq (g u : Data) (hx : Good x) (t : ℕ) :
    rim g u k (addrMSB x) t = cachedCost (tableMSB g) (tableMSB u) x t := by
  have hd : digit k (addrMSB x) (5+k) = x (atRim k) := digit_addr hx (atRim k)
  unfold rim
  rw [hd]
  have v := descent_ok g hx (atRim k) t _ le_rfl
  change _ + 2 * descent _ _ _ (stride k (atRim k).val) _ _ _ _ = _
  rw [v]
  rfl

theorem cap_eq (R : Data) (hx : Good x) (m t : ℕ) :
    cap R k (addrMSB x) m t = EdenLower.IntScan.bound (tableMSB R) x m t := by
  unfold cap EdenLower.IntScan.bound
  split
  · apply congrArg (R (k+1))
    apply encode_ok
    intro i
    unfold EdenLower.group
    rw [cut_ok]
    split
    · rfl
    · rw [digit_nat hx (by omega)]
  · rfl

theorem mirror_eq (hx : Good x) : mirror k (addrMSB x) = addrMSB (rev x) := by
  unfold mirror
  apply encode_ok
  intro i
  have idx : 5+k-i.val = i.rev.val := by rw [Fin.val_rev];omega
  rw [idx,digit_addr hx];rfl

theorem flip_eq (hx : Good x) (t : ℕ) :
    flip k (addrMSB x) t = addrMSB (EdenLower.back x t) := by
  unfold flip
  apply encode_ok
  intro i
  unfold EdenLower.back
  split
  · rfl
  · rw [digit_nat hx (by omega)]

theorem top_eq (hx : Good x) (m : ℕ) :
    top k (addrMSB x) m = addrMSB (EdenLower.high x m) := by
  unfold top
  apply encode_ok
  intro i
  unfold EdenLower.high
  split
  · rfl
  · rw [cut_ok,digit_nat hx (by omega)]

theorem raised_eq (hx : Good x) (m : ℕ) :
    raised k (addrMSB x) m = addrMSB (EdenLower.raised x m) := by
  unfold raised
  apply encode_ok
  intro i
  unfold EdenLower.raised
  rw [cut_ok,digit_addr hx i]

theorem plus_eq (g : Data) (hx : Good x) (m : ℕ) (p : ℤ × ℤ) :
    plus g k (addrMSB x) m p = advance (tableMSB g) x m p := by
  rw [plus,raised_eq hx];rfl

theorem greater_eq (g R u : Data) (hx : Good x) (i : ℕ) (p : ℤ × ℤ) (left : ℕ) :
    greater g R u k (addrMSB x) i p left =
      gaps (tableMSB g) (tableMSB R) (tableMSB u) x i p left := by
  induction left generalizing i p with
  | zero => rfl
  | succ n ih =>
    rw [greater,gaps]
    rw [ih,plus_eq g hx,top_eq hx,cut_ok,digit_nat hx (by omega),
      rim_eq g u (good_high x _),cap_eq R hx]

theorem same_eq (g R u : Data) (hk : k < 5) (hx : Good x) :
    same g R u k (addrMSB x) = sameTests (tableMSB g) (tableMSB R) (tableMSB u) x := by
  unfold same sameTests
  rw [cut_ok]
  apply Bool.eq_iff_iff.mpr
  rw [List.all_eq_true,List.all_eq_true]
  apply forall_congr'
  intro t
  apply forall_congr'
  intro ht
  have hb : ∀ i, EdenLower.back x t i ≤ EdenLower.cut k := by
    intro i
    unfold EdenLower.back
    split
    · exact Nat.le_of_lt_succ (List.mem_range.mp ht)
    · unfold EdenLower.digit
      split
      · exact hx.1 _
      · omega
  dsimp only
  rw [flip_eq hx,at_address hk hb]
  split
  next h => rw [rim_eq g u hx,digit_nat hx (by omega),rim_eq g u ((valid_iff _).mp h),cap_eq R hx]
  next => rfl

theorem ok_eq (g f R u : Data) (hk : k < 5) (hx : Good x) :
    ok g f R u k (addrMSB x) =
    cachedWord (tableMSB g) (tableMSB f) (tableMSB R) (tableMSB u) k x := by
  obtain ⟨hl,_,hf,he⟩ := limits k hk
  unfold ok cachedWord
  rw [at_address hk hx.1]
  dsimp only
  rw [mirror_eq hx,hl,hf,he,cap_eq R hx,same_eq g R u hk hx,rim_eq g u hx,greater_eq g R u hx]
  rfl

theorem lower_of_tests (g f R u : Data)
    (ht : ∀ k < 5, tips g f R k = true)
    (h : ∀ k < 5, ∀ n < count k, tested g f R u k n = true) :
    EdenLower.IntScan.checkAll (tableMSB g) (tableMSB f) (tableMSB R) = true := by
  have bases (k : ℕ) (hk : k < 5) :=
    bases_ok correct_rate g f R u hk (fun n hn ↦ (Bool.and_eq_true_iff.mp (h k hk n hn)).1)
  apply (EdenLower.IntScan.checkAll_iff ..).mpr
  constructor
  · intro j hj
    have q := of_decide_eq_true (ht j hj)
    rw [tip_ok correct_rate _ _ _ hj, (limits j hj).2.1] at q
    exact decide_eq_true q
  · intro j hj y hy
    have hn : addrMSB y < count j := by
      rw [count_ok]
      exact EdenLower.IntScan.Blocks.addrMSB_lt hy.1
    have result : ok g f R u j (addrMSB y) = true := (Bool.and_eq_true_iff.mp (h j hj _ hn)).2
    rw [ok_eq g f R u hj hy,EdenLower.IntScan.Blocks.cachedWord_eq hj (bases j hj)] at result
    exact result

theorem lower_of_whole (g f R u : Data) (h : whole g f R u = true) :
    EdenLower.IntScan.checkAll (tableMSB g) (tableMSB f) (tableMSB R) = true := by
  have pass (j : ℕ) (hj : j < 5) :=
    Bool.and_eq_true_iff.mp (List.all_eq_true.mp h j (List.mem_range.mpr hj))
  apply lower_of_tests g f R u (fun k hk ↦ (pass k hk).1)
  intro k hk n hn
  exact List.all_eq_true.mp (pass k hk).2 n (List.mem_range'_1.mpr ⟨Nat.zero_le _,by omega⟩)

#print axioms EdenLowWire.correct_rate
#print axioms EdenLowWire.limits
#print axioms EdenLowWire.rim_eq
#print axioms EdenLowWire.greater_eq
#print axioms EdenLowWire.same_eq
#print axioms EdenLowWire.ok_eq
#print axioms EdenLowWire.lower_of_tests
#print axioms EdenLowWire.lower_of_whole
end EdenLowWire
