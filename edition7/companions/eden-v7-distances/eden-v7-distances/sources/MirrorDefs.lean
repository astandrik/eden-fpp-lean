import GammaRoutes

/-! Two half-planes and a closed strip of width six. The horizontal edges are
indexed by their left endpoint, the vertical edges by their lower endpoint. -/
open OAI.PlanarFPP EdenAxis EdenGammaPaths
noncomputable section
namespace EdenMirror

abbrev I (H : ℕ) := Fin (2 * H + 1)
def ht (H : ℕ) (i : I H) : ℤ := (i.val : ℤ) - H

def left (m : ℕ) : Set Edge := {e | e.1.1 < (m : ℤ)}
def S (m : ℕ) : Set Edge :=
  {e | (m : ℤ) ≤ e.1.1 ∧ e.1.1 ≤ (m : ℤ) + 6 ∧
    (e.2 = false → e.1.1 < (m : ℤ) + 6)}

def mirrorEdge (n : ℕ) (e : Edge) : Edge :=
  (((n : ℤ) - e.1.1 - (if e.2 then 0 else 1), e.1.2), e.2)

def reflect (n : ℕ) (w : Sample) : Sample := fun e => w (mirrorEdge n e)

def L (m H : ℕ) (i : I H) : Sample → ℝ :=
  restricted (left m) 0 (m, ht H i)

def R (m H : ℕ) (i : I H) (w : Sample) : ℝ :=
  L m H i (reflect (2 * m + 6) w)

def C (m H : ℕ) (i j : I H) : Sample → ℝ :=
  restricted (S m) (m, ht H i) ((m : ℤ) + 6, ht H j)

def U (m H : ℕ) (w : Sample) : ℝ := ⨅ i, L m H i w

end EdenMirror
