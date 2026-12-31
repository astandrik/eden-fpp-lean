import Q7RawSeed
import Q7RawTestR0
import Q7RawTestR1
import Q7RawTestR2
import Q7RawTestR3

/-! Join a verified projected high row and its shared tail. Every term in
the tail is indexed by its actual support, without a dense extrapolation. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 350000

theorem right_ok : GoodR cache := by
  intro n hn
  interval_cases n
  · exact stream_ok _ _ proj0 coverage0
  · exact stream_ok _ _ proj1 coverage1
  · exact stream_ok _ _ proj2 coverage2
  · exact stream_ok _ _ proj3 coverage3

def skip : Terms → Terms
  | [] => []
  | p::ps => if 31 ≤ p.1.1 then p::skip ps else skip ps

def onTail (f : Signal) : Signal
  | none => 0
  | some p => if 31 ≤ p.1 then f (some p) else 0

theorem skip_eq (l : Terms) (f : Signal) :
    total (skip l) f = total l (onTail f) := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    rw [skip]
    split
    · rename_i c
      simp only [total,onTail,c,↓reduceIte,ih]
    · rename_i c
      simp only [total,onTail,if_neg c,mul_zero,zero_add,ih]

def psiRight (r : Coords) (q : Terms) (a : Atm) :=
  scan (fun k ↦ fluxInt01 a (some (point k))) r + total q (fluxInt01 a)

theorem psi_eq (r : Coords) (n : ℕ) (right : SoundR r n)
    {t : Terms} (ht : skip (high n) = t) :
    psiRight r t = psi (push (total basis) (highRow n)) := by
  funext a
  rw [psiRight,right.1,← ht,skip_eq]
  have full : total (high n) = push (total basis) (highRow n) :=
    funext (spread_eq _ _)
  rw [full,psi,← ((total_linear _).pushed _).add]
  apply congrArg (total basis)
  funext b
  unfold run row
  refine Join.score_eq _ _ _ ?_
  intro q hq
  have h : -2 ≤ q.2.1 := Clip.min_level (highRow n) b _
    (show ((q.1:ℝ)/den01,q.2) ∈ G (highRow n) b from List.mem_map.mpr ⟨q,hq,rfl⟩)
  dsimp only [call,onTail]
  rw [point_idx _ h]
  by_cases lo : q.2.1<31
  · rw [if_pos lo,if_neg (not_le.mpr lo),add_zero]
  · rw [if_neg lo,if_pos (le_of_not_gt lo),zero_add]

theorem left_consume (m : ℕ) (s : Terms) (hs : spread (highRow m) footing = s) :
    total s = push (total footing) (highRow m) :=
  hs ▸ funext (spread_eq (highRow m) footing)

end EdenQuad.Raw
#print axioms EdenQuad.Raw.right_ok
#print axioms EdenQuad.Raw.psi_eq
#print axioms EdenQuad.Raw.left_consume
