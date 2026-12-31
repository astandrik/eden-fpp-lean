import Q7ClipBase

noncomputable section
namespace EdenQuad.Clip
open Paid

theorem upper_support (i : Row) (x : ℤ) (t : Fin 4) (p : ℝ × Pt)
    (h : p ∈ G i (some (x,t))) : p.2.1 ≤ max i.h x + 9 := by
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp h
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have h := (Join.span (cls i) (-i.h+x) t r hr).2
  change i.h + r.2.1 ≤ max i.h x+9
  omega

end EdenQuad.Clip
#print axioms EdenQuad.Clip.upper_support
