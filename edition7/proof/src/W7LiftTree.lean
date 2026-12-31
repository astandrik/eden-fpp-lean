import W7BareBody
import W7Speed

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1329
open Finset

def shape : Serial1329.Fast1329.Shape → Fast1329.Shape
  | .tip => .tip
  | .join a b => .join (shape a) (shape b)

theorem shape_size (t : Serial1329.Fast1329.Shape) :
    t.size = (shape t).size := by
  induction t with
  | tip => rfl
  | join l r a b => rw [shape,Serial1329.Fast1329.Shape.size,Fast1329.Shape.size,a,b]

theorem block (l : ℕ) (f : ℤ → ℤ) (c : ℤ) (t : Serial1329.Fast1329.Shape) (i : ℤ) :
    Serial1329.Fast1329.block l f c t i = Fast1329.block l f c (shape t) i := by
  induction t generalizing i with
  | tip => rfl
  | join x y a b =>
    rw [shape,Serial1329.Fast1329.block,Fast1329.block,a,b,shape_size]
    rfl

theorem packed (l : ℕ) (f : ℤ → ℤ) (lo : ℤ) (t : Serial1329.Fast1329.Shape) :
    Serial1329.Fast1329.packedTree l f lo t = Fast1329.packedTree l f lo (shape t) := by
  rw [Serial1329.Fast1329.packedTree,Fast1329.packedTree]
  apply congrArg (fun h : ℤ → ℤ × ℤ => Arithmetic1329.channels.map h)
  funext c
  rw [block]
  rfl

theorem balance : Serial1329.Fast1329.balanced = Fast1329.balanced := by
  funext l f lo n
  rw [Serial1329.Fast1329.balanced,Fast1329.balanced]
  split_ifs
  · rw [packed];rfl
  · rw [packed];rfl
  · rfl
  · rfl

theorem center : Serial1329.Fast1329.center = Fast1329.center := rfl

theorem series :
    Serial1329.Fast1329.boosted = Fast1329.boosted := by
  funext l f g
  unfold Serial1329.Fast1329.boosted Fast1329.boosted
  rw [balance]
  rfl

theorem blended :
    Serial1329.Fast1329.blended = Fast1329.blended := by
  funext a b c d i j
  rw [Serial1329.Fast1329.blended,Fast1329.blended,series,center]
  rfl

#print axioms Bridge1329.balance
#print axioms Bridge1329.center
#print axioms Bridge1329.series
#print axioms Bridge1329.blended
end Bridge1329
