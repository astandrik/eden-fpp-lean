import Q7GainFactor

/-! One contact with three separately rounded nonnegative products per orientation.
    The height for the middle gain is measured from the other leader. -/
noncomputable section
namespace EdenQuad.Channels
open Paid Gain
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

structure Triple where
  outer : ℝ
  middle : ℝ
  inner : ℝ

def prices (l i j : Row) (a : Atm) : Triple :=
  ⟨gainAt l a, ap l a (alpha i), ap l a (fun y ↦ ap i y (alpha j))⟩

def heights (l i j : Row) (a : Atm) : Triple :=
  ⟨height2 l i a, ap l a (height j), height i a⟩

def dot (x y : Triple) :=
  x.outer * y.outer + x.middle * y.middle + x.inner * y.inner

def le (a b : Triple) := a.outer ≤ b.outer ∧ a.middle ≤ b.middle ∧ a.inner ≤ b.inner
def Nonneg (a : Triple) := 0 ≤ a.outer ∧ 0 ≤ a.middle ∧ 0 ≤ a.inner

theorem prices_pos (l i j : Row) (a : Atm) : Nonneg (prices l i j a) :=
  ⟨gainAt_nonneg _ _,ap_nonneg _ _ _ (nonneg i),ap_nonneg _ _ _
    (fun t ↦ ap_nonneg _ t _ (nonneg j))⟩

theorem heights_pos (l i j : Row) (a : Atm) : Nonneg (heights l i j a) := by
  have h (x : Atm) : 0 ≤ atHeight x := by
    cases x with
    | none => exact le_rfl
    | some p => exact dp0 _
  exact ⟨ap_nonneg _ _ _ (fun y ↦ ap_nonneg _ y _ h),
    ap_nonneg _ _ _ (height_nonneg j),height_nonneg i a⟩

theorem oriented (i j l r : Row) (a b : Atm) :
    height i a * ap r b (fun x ↦ ap j x (alpha i)) +
    height2 r j b * gainAt l a + ap r b (height i) * ap l a (alpha i) ≤
    Wallet.side G charge i j (some l) (some r) a b := by
  have first (x : Atm) :
      ap j x (fun u ↦ height i a * alpha i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ height i x * alpha i y) ≤
      ap j x (fun u ↦ charge i a u + charge l u a) +
      ap l a (fun y ↦ charge i x y) :=
    add_le_add (compare j x fun u ↦ add_le_add (income i a u) (globalStep l u a))
      (compare l a fun y ↦ income i x y)
  have h := compare r b
    (f := fun x ↦ ap j x (fun u ↦ height i a * alpha i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ height i x * alpha i y))
    (g := fun x ↦ ap j x (fun u ↦ charge i a u + charge l u a) +
      ap l a (fun y ↦ charge i x y)) first
  simp only [Gain.add,Gain.mul,times] at h
  simp only [Wallet.side,Wallet.outside,pass,act_add]
  exact h

theorem bound (i j l r : Row) (a b : Atm) :
    dot (prices l i j a) (heights r j i b) + dot (prices r j i b) (heights l i j a) ≤
    Wallet.six G charge i j (some l) (some r) a b := by
  unfold dot prices heights Wallet.six
  dsimp only
  linarith only [oriented i j l r a b,oriented j i r l b a]

theorem mono {p h P H : Triple} (p0 : Nonneg p) (h0 : Nonneg H)
    (hp : le p P) (hh : le h H) : dot p h ≤ dot P H := by
  have comp {x y u v : ℝ} (hx : 0 ≤ x) (hv : 0 ≤ v)
      (hu : x ≤ u) (hy : y ≤ v) : x*y ≤ u*v :=
    (mul_le_mul_of_nonneg_left hy hx).trans (mul_le_mul_of_nonneg_right hu hv)
  exact add_le_add (add_le_add (comp p0.1 h0.1 hp.1 hh.1)
    (comp p0.2.1 h0.2.1 hp.2.1 hh.2.1)) (comp p0.2.2 h0.2.2 hp.2.2 hh.2.2)

theorem rounded {i j l r : Row} {a b : Atm} {p q x y : Triple}
    (p0 : Nonneg p) (q0 : Nonneg q)
    (hp : le p (prices l i j a)) (hq : le q (prices r j i b))
    (hx : le x (heights l i j a)) (hy : le y (heights r j i b)) :
    dot p y + dot q x ≤ Wallet.six G charge i j (some l) (some r) a b :=
  (add_le_add (mono p0 (heights_pos _ _ _ _) hp hy)
    (mono q0 (heights_pos _ _ _ _) hq hx)).trans (bound i j l r a b)

end EdenQuad.Channels
#check EdenQuad.Channels.bound
#check EdenQuad.Channels.rounded
#print axioms EdenQuad.Channels.prices_pos
#print axioms EdenQuad.Channels.heights_pos
#print axioms EdenQuad.Channels.bound
#print axioms EdenQuad.Channels.rounded
