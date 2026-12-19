import W6BareBody
import W6Speed

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1184
open Finset

def shape : Serial1184.Fast1184.Shape → Fast1184.Shape
  | .tip => .tip
  | .join a b => .join (shape a) (shape b)

theorem shape_size (t : Serial1184.Fast1184.Shape) :
    t.size = (shape t).size := by
  induction t with
  | tip => rfl
  | join l r a b => rw [shape,Serial1184.Fast1184.Shape.size,Fast1184.Shape.size,a,b]

theorem block (l : ℕ) (f : ℤ → ℤ) (c : ℤ) (t : Serial1184.Fast1184.Shape) (i : ℤ) :
    Serial1184.Fast1184.block l f c t i = Fast1184.block l f c (shape t) i := by
  induction t generalizing i with
  | tip => rfl
  | join x y a b =>
    rw [shape,Serial1184.Fast1184.block,Fast1184.block,a,b,shape_size]
    rfl

theorem packed (l : ℕ) (f : ℤ → ℤ) (lo : ℤ) (t : Serial1184.Fast1184.Shape) :
    Serial1184.Fast1184.packedTree l f lo t = Fast1184.packedTree l f lo (shape t) := by
  rw [Serial1184.Fast1184.packedTree,Fast1184.packedTree]
  apply congrArg (fun h : ℤ → ℤ × ℤ => Arithmetic1184.channels.map h)
  funext c
  rw [block]
  rfl

theorem balance : Serial1184.Fast1184.balanced = Fast1184.balanced := by
  funext l f lo n
  rw [Serial1184.Fast1184.balanced,Fast1184.balanced]
  split_ifs
  · rw [packed];rfl
  · rw [packed];rfl
  · rfl
  · rfl

theorem center : Serial1184.Fast1184.center = Fast1184.center := rfl

theorem series :
    Serial1184.Fast1184.boosted = Fast1184.boosted := by
  funext l f g
  unfold Serial1184.Fast1184.boosted Fast1184.boosted
  rw [balance]
  rfl

theorem blended :
    Serial1184.Fast1184.blended = Fast1184.blended := by
  funext a b c d i j
  rw [Serial1184.Fast1184.blended,Fast1184.blended,series,center]
  rfl

#print axioms Bridge1184.balance
#print axioms Bridge1184.center
#print axioms Bridge1184.series
#print axioms Bridge1184.blended
end Bridge1184
