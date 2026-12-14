import LowWire
import BaseSound

/-! No assumption about an offline table generator is needed. All auxiliary prices are
checked over the whole support before being used in a shifted row. -/
namespace EdenLowWire
open EdenBaseFast
open EdenLower (Word Good atRim rev lastGap)
open EdenLower.IntScan (good_high valid_iff)
open Quinn
open EdenLower.IntScan.Blocks (addrMSB tableMSB cachedCost advance)

set_option maxHeartbeats 1500000
variable {k n : ℕ} {x : Word k}

theorem correct_rate : RateOK 13728492 := by intro g f R j w; rfl

theorem limits (k : ℕ) (hk : k < 6) : bottom k = lowerZ k ∧ tipLimit k = rawTip k ∧
    floorLimit k = ceilingZ k ∧ limit k = lastGap k := by
  interval_cases k <;> decide +kernel

theorem ceiling_ok (k : ℕ) (hk : k < 6) : topPrice k = upperZ k := by
  interval_cases k <;> decide +kernel

theorem at_address (hk : k < 6) (hx : ∀ i, x i ≤ EdenLower.cut k) :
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
    cap R k (addrMSB x) m t = Quinn.bound6 (tableMSB R) x m t := by
  unfold cap Quinn.bound6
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

end EdenLowWire
