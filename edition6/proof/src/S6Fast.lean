import S6Tree
namespace EdenSix
set_option autoImplicit false

def shine (i : Nat) (r : Cut) : Nat :=
  ((r.row ⟨i%4,by omega⟩) >>> (160*(i/4))) % 2^64

def light (f : Cut → Nat) : Tree → Nat
  | .piece n w r => f r * short n w
  | .shift k u => light f u <<< (160*k)
  | .branch l k u => light f l + (light f u <<< (160*k))

def fast (u : Tree) (i : Nat) : Int :=
  (light (shine i) u:Int) - ((light (fun _ ↦ 1) u <<< 63:Nat):Int)
end EdenSix
