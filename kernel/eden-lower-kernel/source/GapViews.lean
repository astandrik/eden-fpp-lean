import TraceParts
import RimE
import Rises
import ClipBand

/-! Exact data for the comparison of bands. The large arrays in Grid remain
unchanged. Cached expressions must first prove Same against these functions. -/
namespace Wide.Trace
open EdenStencil EdenBaseFast LatticeNums

def margin (k m : Nat) : Int :=
  if m = cut k then
    match k with
    | 2 => 187805
    | 3 => 42420
    | _ => 0
  else 0

def selection (k a : Nat) :=
  if a = 0 then Wide.Affine.allLanes (stride k 0) else middle k

def model (k a g u r mask : Nat) : Band where
  size := stride k 0
  initial := band k a g
  first := rimB k a 0 g u
  active := mask
  raised m := upB k a m g
  other m := raisedTopB k m (rimB k 0 (min (cut k) (a+m)) g u)
  cap m := groupedB k a m 0 r
  reserve m := margin k m

noncomputable def actual (k a : Nat) :=
  model k a (G k) (U k) (R (k+1)) (selection k a)

/-- Canonicalize saturated indices before selecting cached vectors. Passing the
lookup functions abstractly keeps conversion independent of the large numerical data. -/
def bundle (k a x y mask : Nat) (lo hi bd : Nat → Nat → Nat) : Band where
  size := stride k 0
  initial := x
  first := y
  active := mask
  raised m := lo (min a (cut k - m)) m
  other m := hi (min (cut k) (a+m)) m
  cap m := bd (min a (cut (k+1) - m)) m
  reserve m := margin k m

noncomputable def canonical (k a : Nat) :=
  bundle k a (band k a (G k)) (rimB k a 0 (G k) (U k)) (selection k a)
    (fun q j ↦ upB k q j (G k))
    (fun q j ↦ raisedTopB k j (rimB k 0 q (G k) (U k)))
    (fun q j ↦ groupedB k q j 0 (R (k+1)))

private theorem reduce_up (k a m x : Nat) :
    upB k (min a (cut k-m)) m x = upB k a m x := by
  have ez : (0:Nat) ≠ 5+k := by omega
  simp only [upB,transformB,if_neg ez,
    show min (cut k) (min a (cut k-m)+m) = min (cut k) (a+m) by omega]

private theorem reduce_cap (k a m x : Nat) :
    groupedB k (min a (cut (k+1)-m)) m 0 x = groupedB k a m 0 x := by
  simp only [groupedB,
    show min (cut (k+1)) (min a (cut (k+1)-m)+m) = min (cut (k+1)) (a+m) by omega]

theorem canonical_eq (k a : Nat) : canonical k a = actual k a := by
  simp only [canonical,bundle,actual,model,reduce_up,reduce_cap]

end Wide.Trace
