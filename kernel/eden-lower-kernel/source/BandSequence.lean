import BandConcrete
namespace EdenBands

def Checked (k lo hi : Nat) : Prop :=
  ∀ a, lo ≤ a → a < hi → pass k a = true

theorem single {k a : Nat} (h : pass k a = true) : Checked k a (a+1) := by
  intro i hl hu
  rwa [show i = a by omega]

theorem merge {k a b c : Nat} (left : Checked k a b) (right : Checked k b c) :
    Checked k a c := by
  intro i hl hu
  rcases Nat.lt_or_ge i b with h | h
  · exact left i hl h
  · exact right i h hu

end EdenBands
