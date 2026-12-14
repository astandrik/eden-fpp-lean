import GeoAlign
import GeoLabels

/-! Compare bit numbers in the enlarged mask to actual frame addresses. -/
open EdenUpper OAI.PlanarFPP
namespace EdenBits

def address (k : ℕ) : Address := (1 - ((k / 13:ℕ):ℤ),↑(k%13))

lemma old_address (i : ℕ) (hi : i < 39) : address (13+i) = addr (label i) := by
  refine Prod.ext ?_ ?_
  · simp only [address,addr,label]
    omega
  · simp only [address,addr,label]
    congr 1
    omega

lemma arrival_address (a : ℕ) : address (arrival a) = (slot a).target := by
  have ha : a%4 < 4 := Nat.mod_lt _ (by decide)
  unfold arrival slot
  generalize a%4 = z at *
  interval_cases z <;> refine Prod.ext ?_ ?_
  all_goals simp only [address,Slot.target,addr,label,direction,Step.delta]
  all_goals first | omega | skip
  all_goals
    simp only [Nat.add_mod, Nat.mod_mod,Nat.mul_mod_left,zero_add,
      ZMod.natCast_mod,Nat.cast_add,Nat.cast_one,Int.cast_one,Int.cast_zero,
      Int.cast_neg,add_zero]
  all_goals norm_num
  · decide
  · decide
  · rw [show (13:ZMod 13) = 0 by decide,zero_add,show (12:ZMod 13) = -1 by decide]

lemma oriented_div (i v : ℕ) : oriented i v / 13 = i/13 := by
  unfold oriented rotated faced reflected
  split <;> omega

lemma oriented_row (i v : ℕ) :
    ((oriented i v % 13:ℕ):ZMod 13) = (frame v).act (label i).2 := by
  have e : oriented i v % 13 = (faced i v % 13 + v%13)%13 := by
    unfold oriented rotated
    omega
  rw [e,ZMod.natCast_mod,Nat.cast_add]
  simp only [faced,frame,Frame.act,label,decide_eq_true_eq]
  split
  next h =>
    have er : reflected i % 13 = (13-i%13)%13 := by unfold reflected; omega
    rw [er,ZMod.natCast_mod,Nat.cast_sub (by omega : i%13 ≤ 13),ZMod.natCast_self]
    ring
  next => rw [add_comm]

lemma oriented_address (i v d : ℕ) (hi : i < 39) (hd : 13*d ≤ 13+oriented i v) :
    address (13+oriented i v-13*d) = rebase d (frame v) (label i) := by
  refine Prod.ext ?_ ?_
  · simp only [address,rebase,addr,label]
    have := oriented_div i v
    omega
  · have eq : (13+oriented i v-13*d)%13 = oriented i v % 13 := by omega
    simp only [address,rebase,eq,oriented_row]

end EdenBits
