import Q7Local
import Q7Expected

/-! Six nonnegative payments at a contact, one signed correction per row and
orientation. The skipped neighbour at either end is absent. -/
noncomputable section
namespace EdenQuad.Wallet
open Finset
set_option autoImplicit false

abbrev Charge := Row → Two

def applied (G : Rule) (P Q : Two) (q : Charge) : Charge :=
  fun i a b ↦ act (G i b) (P a) - Q a b + q i a b

def outside (w : Charge) (l : Option Row) (a b : Atm) : ℝ :=
  match l with
  | none => 0
  | some i => w i a b

def side (G : Rule) (w : Charge) (i j : Row)
    (l r : Option Row) (a b : Atm) : ℝ :=
  pass G r b (fun x ↦
    act (G j x) (fun u ↦ w i a u + outside w l u a) +
    pass G l a (fun y ↦ w i x y))

def six (G : Rule) (w : Charge) (i j : Row)
    (l r : Option Row) (a b : Atm) : ℝ :=
  side G w i j l r a b + side G w j i r l b a

def Local (G : Rule) (I : Two) (E : Charge) (w : Charge) (eps lam : ℝ) : Prop :=
  ∀ i j l r a b, PairOK i j l r a b →
    pairValue G I E i j l r a b ≤ eps + lam * six G w i j l r a b

def receive (G : Rule) (w : Charge) (xs : List Row) (i : ℕ) : ℝ :=
  match xs[i]? with
  | none => 0
  | some j => both G (xs.take (i-1)).reverse (xs.drop (i+1)) (w j)

def send (G : Rule) (w : Charge) (xs : List Row) (i : ℕ) : ℝ :=
  match xs[i]? with
  | none => 0
  | some j => both G (xs.drop (i+2)) (xs.take i).reverse (w j)

def Lag (G : Rule) (w q : Charge) : Prop :=
  ∀ (xs : List Row) (i : ℕ), i < xs.length →
    receive G q xs i ≤ 1/10^24 + (1/50000:ℝ) *
      ((if i=0 then 0 else send G w xs (i-1)) +
        ∑ t ∈ range 55, receive G w xs (i+1+t))

def quote (n : ℕ) (eps lam : ℝ) :=
  (n:ℝ)*eps + 3*lam * (1 + 2*((n:ℝ)+1)/10^24) / (1 - 12/10000)

end EdenQuad.Wallet
