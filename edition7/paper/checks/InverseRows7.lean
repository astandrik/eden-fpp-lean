import Shared7
import Anytime7

/-! A checkable spatial interval at any time, given two rational witnesses. -/
noncomputable section
namespace V7Front
open IndependentAxis V7Anytime
set_option autoImplicit false
set_option maxHeartbeats 3600000
set_option maxRecDepth 32000

def Located (t : ℝ) (p q : ℕ) (w : IndependentAxis.Field) : Prop :=
  p ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧ extent (front w) t ≤ q

def Certified (t : ℝ) (p q : ℕ) : Prop :=
  ∀ w : IndependentAxis.Field, band low high w → Grid w → Located t p q w

theorem two_lines {m n : ℕ} {t a b c d : ℝ}
    (l : Bounds m a b) (r : Bounds (n+1) c d)
    (hm : 0 < m) (ht : 0 ≤ t) (reached : b ≤ t) (missed : t < c) :
    Certified t m n := by
  intro w h g
  obtain ⟨i,j,k⟩ := bounds h g hm (Nat.succ_pos n) ht
    (l.2.trans reached) (missed.trans_le r.1)
  exact ⟨i,j,Nat.le_of_lt_succ k⟩

theorem one_line {n : ℕ} {t c d : ℝ}
    (r : Bounds (n+1) c d) (ht : 0 ≤ t) (missed : t < c) :
    Certified t 0 n := by
  intro w h g
  obtain ⟨i,k⟩ := g t ht
  refine ⟨Nat.zero_le _,i,Nat.le_of_lt_succ (lt_of_not_ge ?_)⟩
  intro bad
  exact (missed.trans_le (r.1.trans (h _ (Nat.succ_pos n)).1)).not_ge ((k _).2.mp bad)

theorem zero : Certified 0 0 0 := by
  intro w h g
  have h1 : 0 < line 1 w :=
    (EdenDistance.lower_pos (by norm_num [lowerRate] : 0 < lowerRate) δ
      (by decide : 0 < (1:ℕ))).trans_le (h 1 (by decide)).1
  obtain ⟨e,hf⟩ := g 0 le_rfl
  refine ⟨Nat.zero_le _,e,Nat.le_of_lt_succ (lt_of_not_ge ?_)⟩
  exact fun bad ↦ h1.not_ge ((hf 1).2.mp bad)

end V7Front
#print axioms V7Front.zero
#print axioms V7Front.two_lines
#print axioms V7Front.one_line
