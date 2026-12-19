import S6Numeric
namespace EdenSix
set_option autoImplicit false
set_option maxRecDepth 24000
set_option exponentiation.threshold 30000000

def digitMark (a b : Nat) : Nat :=
  span 160 (1 <<< 159) (b-a) <<< (160*(23+a))

def raster (d m : Nat) (forced : Bool) (t : Nat) : Nat :=
  let u := t/104%3
  let j := t%104/4
  let center := 54-d
  let s := center+(j-12)
  let strong := u==0 || 10≤j
  if forced then
    if strong then digitMark s (s+1) ||| digitMark (s+u+1) 108 else 0
  else if j==25 && u != 0 then 0
  else if strong then digitMark (16-d) 108
  else digitMark (16-d) (center-m) ||| digitMark center (center+1)

def panelMask (d m : Nat) (forced : Bool) (group : Nat) : Nat :=
  pack (160*154) ((List.range 12).map fun k ↦ raster d m forced (12*group+k))

def mask (d m : Nat) (forced : Bool) : Nat :=
  pack (160*154*12) ((List.range 26).map fun group ↦ panelMask d m forced group)

end EdenSix
