import Q7SNumeric
namespace EdenSeven
set_option autoImplicit false
set_option maxRecDepth 24000
set_option exponentiation.threshold 30000000

def digitMark (a b : Nat) : Nat :=
  span 256 (1 <<< 255) (b-a) <<< (256*(23+a))

def raster (d m : Nat) (forced : Bool) (t : Nat) : Nat :=
  let u := t/104%4
  let j := t%104/4
  let center := 54-d
  let s := center+(j-12)
  let strong := u==0 || 10≤j || (u==3 && 9≤j)
  if forced && m != 3 then
    if strong then
      if u==3 then digitMark s (s+2) ||| digitMark (s+3) 108
      else digitMark s (s+1) ||| digitMark (s+u+1) 108
    else 0
  else if j==25 && u != 0 then 0
  else
    let start := if forced then s-1 else 16-d
    if strong then digitMark start 108
    else if u==3 then digitMark start (s+2)
    else if m==3 then digitMark start (s-2) ||| digitMark (s-1) (s+1)
    else digitMark start (s-m) ||| digitMark s (s+1)

def panelMask (d m : Nat) (forced : Bool) (group : Nat) : Nat :=
  pack (256*154) ((List.range 16).map fun k ↦ raster d m forced (16*group+k))

def mask (d m : Nat) (forced : Bool) : Nat :=
  pack (256*154*16) ((List.range 26).map fun group ↦ panelMask d m forced group)

end EdenSeven
