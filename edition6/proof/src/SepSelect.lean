import SepRead
import S6Checks

/-! A short selection vector is aligned by its local origin, then assigned to the corresponding dual ray. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

open EdenSix (Cut Tree Chart)

def patch (o n w : ℕ) := EdenSix.short n w <<< (160*o)
def picked (d o n w : ℕ) (r : Cut) : Ray :=
  ⟨EdenSix.col d r, EdenSix.small r, EdenSix.big r,
    fun t z ↦ digit 160 (patch o n w) (addr t z)⟩

def flat (d o : ℕ) : Tree → List Ray
  | .piece n w r => [picked d o n w r]
  | .shift s a => flat d (o+s) a
  | .branch l k a => flat d o l ++ flat d (o+k) a

theorem picked_size {o n : ℕ} (w : ℕ) (h : o+n ≤ size) :
    patch o n w < 2^(160*size) := by
  have a : EdenSix.short n w < 2^(160*n) :=
    masked_size (by decide : 0 < 160) (by decide : 1 < 2^160) n w
  rw [patch,Nat.shiftLeft_eq]
  apply lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right a (Nat.pow_pos (by decide)))
  rw [← pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem picked_num (o n w k : ℕ) : digit 160 (patch o n w) k ≤ 1 := by
  rw [digit,patch]
  by_cases h : k < o
  · have e : 160*o = 160*k + 160 + 160*(o-k-1) := by omega
    rw [e,Nat.shiftLeft_eq,pow_add,pow_add,Nat.shiftRight_eq_div_pow]
    rw [show EdenSix.short n w * (2^(160*k)*2^160*2^(160*(o-k-1))) =
      (EdenSix.short n w * 2^(160*(o-k-1)) * 2^160)*2^(160*k) by ring,
      Nat.mul_div_cancel _ (Nat.pow_pos (by decide)),Nat.mul_mod_left]
    exact Nat.zero_le _
  rw [show 160*k=160*o+160*(k-o) by omega, Nat.shiftRight_add,
    Nat.shiftLeft_shiftRight]
  by_cases e : k-o<n
  · exact masked_digit (by decide : 0 < 160) (by decide : 1<2^160) w e
  have a : EdenSix.short n w < 2^(160*n) :=
    masked_size (by decide : 0 < 160) (by decide : 1 < 2^160) n w
  rw [Nat.shiftRight_eq_div_pow,Nat.div_eq_of_lt (a.trans_le
    (Nat.pow_le_pow_right (by decide) (by omega : 160*n ≤ 160*(k-o))))]
  simp

theorem patch_match {o n : ℕ} (w : ℕ) (h : o+n ≤ size) :
    Matches (patch o n w) 1 (fun t z ↦ digit 160 (patch o n w) (addr t z)) := by
  refine ⟨_,as_plane (m:=154) (n:=312) (w:=160) (picked_size w h),?_,fun _ _ _ _ _ ↦ rfl⟩
  intro i _ j _
  rw [abs_of_nonneg (Int.natCast_nonneg _)]
  exact_mod_cast picked_num o n w (154*j+i)

theorem flat_positive (d o : ℕ) (s : Tree) (t : ℕ) (z : ℤ) :
    ∀ r ∈ flat d o s, 0 ≤ r.select t z := by
  induction s generalizing o with
  | piece n w c =>
    intro r h
    rw [flat,List.mem_singleton] at h
    rw [h]
    exact Int.natCast_nonneg _
  | shift k a ih => exact ih _
  | branch l k a p q =>
    intro r h
    rw [flat,List.mem_append] at h
    exact h.elim (p _ _) (q _ _)

theorem fee_mix {d o : ℕ} (s : Tree) (valid : EdenSix.sane o s = true)
    {f : Cut → ℤ} (g : Ray → ℤ) (cap : ∀ r, |f r| ≤ 2^63)
    (rep : ∀ n w o r, g (picked d o n w r) = f r) :
    Matches (EdenSix.emit f s <<< (160*o)) ((EdenSix.count s:ℤ) * 2^63)
      (fun t z ↦ mix (flat d o s) t z g) := by
  induction s generalizing o with
  | piece n w r =>
    have a := (patch_match w (show o+n ≤ size from of_decide_eq_true valid)).mul (f r)
    have b : EdenSix.emit f (.piece n w r) <<< (160*o) = f r * patch o n w := by
      simp only [EdenSix.emit,patch,Int.shiftLeft_eq,Nat.shiftLeft_eq,Int.natCast_mul,
        Int.natCast_pow,Nat.cast_ofNat,mul_assoc]
    rw [b]
    refine (a.mono (by simp only [EdenSix.count,Int.natCast_one,mul_one,one_mul];exact cap r)).congr ?_
    intro t _ z _ _
    rw [flat,mix_cons,rep]
    simp only [mix,List.map_nil,List.sum_nil,add_zero]
    exact mul_comm _ _
  | shift k r ih =>
    rw [EdenSix.emit,Int.shiftLeft_eq,Int.shiftLeft_eq,mul_assoc,← pow_add,
      Nat.add_comm (160*k),← Nat.mul_add,← Int.shiftLeft_eq]
    exact ih (o:=o+k) valid
  | branch l k r p q =>
    have v := Bool.and_eq_true_iff.mp valid
    have a := (p (o:=o) v.1).add (q (o:=o+k) v.2)
    have eq : EdenSix.emit f (.branch l k r) <<< (160*o) =
        (EdenSix.emit f l <<< (160*o)) + (EdenSix.emit f r <<< (160*(o+k))) := by
      rw [EdenSix.emit,Int.shiftLeft_eq,Int.shiftLeft_eq,Int.shiftLeft_eq,Int.shiftLeft_eq,
        add_mul,mul_assoc,← pow_add,Nat.mul_add,Nat.add_comm (160*k)]
    rw [eq,EdenSix.count,Int.natCast_add,add_mul]
    exact a.congr fun _ _ _ _ _ ↦ by simp [flat,mix]

end EdenTri.GridFee
#print axioms EdenTri.GridFee.picked_num
#print axioms EdenTri.GridFee.patch_match
#print axioms EdenTri.GridFee.fee_mix
