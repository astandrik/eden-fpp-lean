import Q7STree
namespace EdenSeven
set_option autoImplicit false

def shine (i : Nat) (r : Cut) : Nat :=
  ((r.row ⟨i%4,by omega⟩) >>> (256*(i/4))) % 2^96

def light (f : Cut → Nat) : Tree → Nat
  | .piece n w r => f r * short n w
  | .shift k u => light f u <<< (256*k)
  | .branch l k u => light f l + (light f u <<< (256*k))

def fast (u : Tree) (i : Nat) : Int :=
  (light (shine i) u:Int) - ((light (fun _ ↦ 1) u <<< 95:Nat):Int)
end EdenSeven
