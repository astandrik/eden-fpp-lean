import GeoDistinct
import PriceOps

/-! Boolean stages used for every column-major block, without importing Mathlib.
Each block may be checked as a whole, or by proving geometry and price separately. -/
namespace EdenCap

def shapes (n src : Nat) (groups dst : Nat → Nat) (len : Nat) : Bool :=
  WideGeo.separate n len groups &&
    (List.range len).all fun j ↦ WideGeo.check n src (dst j) (groups j)

def accept (n src : Nat) (groups dst : Nat → Nat) (len : Nat) : Bool :=
  shapes n src groups dst len && EdenPay.paid n src groups dst len

end EdenCap
