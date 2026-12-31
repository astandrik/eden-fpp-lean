import MirrorDefs

noncomputable section
namespace EdenMirror
open OAI.PlanarFPP EdenAxis EdenGammaPaths

def tailEdges (m : ℕ) : Set Edge := {e | (m : ℤ) ≤ e.1.1}

def B (m H : ℕ) (i : I H) : Sample → ℝ :=
  restricted (tailEdges m) (m, ht H i) ((↑(2*m+6) : ℤ), 0)

end EdenMirror
