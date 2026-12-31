import RectExact

/-! The open row drift in height coordinates. The prefix is in forward order. -/
noncomputable section
namespace EdenWall
set_option autoImplicit false

def pair (F : List ℤ → ℝ) (ps : List ℤ) (i : ℤ) : List ℤ → ℝ
  | [] => 0
  | j :: js =>
      (∑ k ∈ Finset.Ioc i j, (F (ps ++ k::j::js) - F (ps ++ i::j::js))) +
      (∑ k ∈ Finset.Ioc j i, (F (ps ++ i::k::js) - F (ps ++ i::j::js)))

def front (F : List ℤ → ℝ) : List ℤ → List ℤ → ℝ
  | _, [] => 0
  | ps, i :: is =>
      (F (ps ++ (i+1)::is) - F (ps ++ i::is)) +
      pair F ps i is + front F (ps ++ [i]) is

def drift (F : List ℤ → ℝ) (hs : List ℤ) : ℝ := front F [] hs

end EdenWall
