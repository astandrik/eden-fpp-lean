import PortEval7
import Linear7

/-! The two lists start at the coefficients of #1329. Every entry is an
integer numerator on the same 10^17 grid. No positivity is assumed here. -/
namespace Port7
open Box7 Signed1329 Arithmetic1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 40000

def e0 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
def e1 : Change := ⟨1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
def e2 : Change := ⟨0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
def e3 : Change := ⟨0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩
def e4 : Change := ⟨0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0⟩
def e5 : Change := ⟨0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0⟩
def e6 : Change := ⟨0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0⟩
def e7 : Change := ⟨0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0⟩
def e8 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0⟩
def e9 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0⟩
def e10 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0⟩
def e11 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0⟩
def e12 : Change := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1⟩

def axial (x : Change) : List ℤ :=
  [(172380239453896256) + x.x1,
   (14569328959996136) + x.x2,
   (12832541078075352) + x.x3,
   (2200348089911276) + x.x4,
   (-1098463619842476) + x.x5,
   (503199972612339) + x.x6,
   (-201982943906108) + x.x7,
   (-26707328783962) + x.x8]
def edge (x : Change) : List ℤ :=
  [(61006774790) + x.x9,
   (220663240573) + x.x10,
   (-901762511864) + x.x11,
   (-1505543386014) + x.x12]

def primitive (f : Change → ℤ) : Box7.Row :=
  ⟨f e0,
    f e1 - f e0,
    f e2 - f e0,
    f e3 - f e0,
    f e4 - f e0,
    f e5 - f e0,
    f e6 - f e0,
    f e7 - f e0,
    f e8 - f e0,
    f e9 - f e0,
    f e10 - f e0,
    f e11 - f e0,
    f e12 - f e0⟩

def Aff (f : Change → ℤ) := ∀ x : Change, f x = evaluate (primitive f) x

theorem constant (k : ℤ) : Aff (fun _ => k) := by
  intro x
  simp [primitive,evaluate]

variable {p q : Change → ℤ}
theorem Aff.add (a : Aff p) (b : Aff q) : Aff fun x => p x + q x := by
  intro x
  dsimp only
  rw [a x,b x]
  simp only [evaluate,primitive]
  ring
theorem Aff.sub (a : Aff p) (b : Aff q) : Aff fun x => p x - q x := by
  intro x
  dsimp only
  rw [a x,b x]
  simp only [evaluate,primitive]
  ring
theorem Aff.right (a : Aff p) (k : ℤ) : Aff fun x => p x * k := by
  intro x
  dsimp only
  rw [a x]
  simp only [evaluate,primitive]
  ring
theorem Aff.left (a : Aff p) (k : ℤ) : Aff fun x => k * p x := by
  simp_rw [mul_comm k]
  exact a.right k

theorem aff_tot (s : List ℤ) (F : Change → ℤ → ℤ)
    (h : ∀ i, Aff fun x => F x i) : Aff fun x => tot s (F x) := by
  unfold tot
  suffices bigger : ∀ (p : Change → ℤ), Aff p →
      Aff (fun x => s.foldl (fun a j => a + F x j) (p x)) from
    bigger _ (constant 0)
  induction s with
  | nil => exact fun _ hp => hp
  | cons i l ih =>
    intro p hp
    exact ih _ (hp.add (h i))

theorem coord1 : Aff (fun x => x.x1) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord2 : Aff (fun x => x.x2) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord3 : Aff (fun x => x.x3) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord4 : Aff (fun x => x.x4) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord5 : Aff (fun x => x.x5) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord6 : Aff (fun x => x.x6) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord7 : Aff (fun x => x.x7) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord8 : Aff (fun x => x.x8) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord9 : Aff (fun x => x.x9) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord10 : Aff (fun x => x.x10) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord11 : Aff (fun x => x.x11) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem coord12 : Aff (fun x => x.x12) := by
  intro v
  simp [primitive,evaluate,e0,e1,e2,e3,e4,e5,e6,e7,e8,e9,e10,e11,e12]

theorem axial_aff (k : ℤ) : Aff (fun x => seqVal (axial x) k) := by
  unfold seqVal
  generalize ((k-1).toNat) = j
  rcases j with _|j
  · exact (constant (172380239453896256)).add coord1
  rcases j with _|j
  · exact (constant (14569328959996136)).add coord2
  rcases j with _|j
  · exact (constant (12832541078075352)).add coord3
  rcases j with _|j
  · exact (constant (2200348089911276)).add coord4
  rcases j with _|j
  · exact (constant (-1098463619842476)).add coord5
  rcases j with _|j
  · exact (constant (503199972612339)).add coord6
  rcases j with _|j
  · exact (constant (-201982943906108)).add coord7
  rcases j with _|j
  · exact (constant (-26707328783962)).add coord8
  exact constant 0

theorem edge_aff (k : ℤ) : Aff (fun x => seqVal (edge x) k) := by
  unfold seqVal
  generalize ((k-1).toNat) = j
  rcases j with _|j
  · exact (constant (61006774790)).add coord9
  rcases j with _|j
  · exact (constant (220663240573)).add coord10
  rcases j with _|j
  · exact (constant (-901762511864)).add coord11
  rcases j with _|j
  · exact (constant (-1505543386014)).add coord12
  exact constant 0

theorem op_aff (u v : ℕ) (d : ℤ) (h : Vec) (i : ℤ) :
    Aff (fun x => op (axial x) (edge x) u v d h i) := by
  unfold op
  apply Aff.sub
  · apply Aff.right
    apply Aff.sub (constant _)
    unfold forward
    exact aff_tot _ _ (fun j => (axial_aff j).right _)
  · unfold rim
    exact aff_tot _ _ (fun j => (edge_aff j).right _)

theorem compact_aff (u v : ℕ) (d : ℤ) (l r : ℕ) :
    Aff (fun x => compact (axial x) (edge x) u v d l r) := by
  simp only [compact_eq, sideAt]
  refine aff_tot _ _ fun i => ?_
  apply Aff.sub _ (constant _)
  apply Aff.add _ (constant _)
  exact (op_aff _ _ _ _ _).left _

def priceAt (d u v l r : ℕ) (x : Change) := contact (axial x) (edge x) d u v l r

theorem price_aff (d u v l r : ℕ) : Aff (priceAt d u v l r) :=
  (compact_aff u v d l r).add (compact_aff v u (-(d:ℤ)) r l)

#print axioms op_aff
#print axioms price_aff
end Port7
