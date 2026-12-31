import Q7RawRproof
import Q7RawConnect

/-! The four families of finite tables suffice to establish the complete
unrounded polynomial. No block-specific lookup is used as its own reference. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 350000

def cost (d m n : ℕ) (x : ℤ) (s : Fin 4) (a : Atm) :=
  edgeInt01 (lowRow d m) (some (x,s)) a +
  4*10^26*jumpSum01 (lowRow d m) (highRow n) (some (x,s)) a

theorem idx_point (k : ℕ) : idx (point k).1 (point k).2 = k := by
  unfold point idx
  dsimp only
  omega

theorem after_support (d m n : ℕ) (x : ℤ) (s : Fin 4) (p : Pt)
    (h : 31≤ p.1+(d:ℤ)) (high : 13≤p.1) :
    cost d m n x s (some p) = 0 := by
  let i := lowRow d m
  let j := highRow n
  let a := some (x,s)
  have e : edgeInt01 i a (some p) = 0 := by
    have q := Clip.edge_second_high i p.1 p.2 a (by simp only [i,lowRow]; omega)
    rw [edge01_eq,div_eq_iff fd01_pos.ne',zero_mul] at q
    exact_mod_cast q
  have z : jumpSum01 i j a (some p) = 0 := by
    have no : ¬ j.h + 2 < i.h := by simp [i,j,lowRow,highRow]
    have zero : repair1 i j = 0 := by simp [repair1,i,j,lowRow,highRow, show ¬ (1:ℤ) < -(d:ℤ) by omega, show ¬ (2:ℤ) < -(d:ℤ) by omega]
    have nil : repair2 i j = 0 := if_neg (fun t ↦ no t.2)
    rw [jumpSum01,zero,nil,zero_mul,zero_mul,add_zero,add_zero,range_eq]
    apply sum_eq_zero
    intro r hr
    rw [mem_Ioc] at hr
    simp only [i,j,lowRow,highRow] at hr
    rw [Paid.hit]
    split
    · exact incInt_high_right _ _ _ _ (by simp only [i,lowRow]; omega)
        (by simp only [rise]; omega)
    · rfl
  change edgeInt01 i a (some p)+4*10^26*jumpSum01 i j a (some p) = _
  rw [e,z,mul_zero,add_zero]

theorem outer_restore (d m n : ℕ) (x : ℤ) (s : Fin 4) :
    push (total basis) (highRow n) (call (fun k ↦ cost d m n x s (some (point k)))) =
      total basis (partInt01 (lowRow d m) (highRow n) (some (x,s))) := by
  apply congrArg (total basis)
  funext a
  unfold run row partInt01
  refine Join.score_eq _ _ _ ?_
  intro p hp
  have t : -2 ≤ p.2.1 := by
    have e : ((p.1:ℝ)/den01,p.2) ∈ G (highRow n) a := List.mem_map.mpr ⟨p,hp,rfl⟩
    exact Clip.min_level (highRow n) a _ e
  change call _ (some p.2) = cost d m n x s (some p.2)
  rw [call]
  split
  · rw [point_idx _ t]
  · exact (after_support d m n x s p.2 (by omega) (by omega)).symm

theorem front_result {d m n : ℕ} {x : ℤ} {s : Fin 4} {c : Cache}
    (ends : GoodE c) (steps : GoodA c) (right : GoodR c)
    (hd : d≤16) (hm : m ≤ 3) (hn : n ≤ 3) (hx : window d x) :
    frontWord d (c.R n) (prefixLine (c.E m) c.A d m n (x+d) s) =
      total basis (partInt01 (lowRow d m) (highRow n) (some (x,s))) := by
  obtain ⟨aligned,tail⟩ := right n hn
  have span : -29 ≤ x+d ∧ x+d ≤ 55 := by unfold window at hx; omega
  rw [frontWord,packed_eq ends steps hd hm span.1,← outer_restore,← aligned]
  apply sample_sum _ _ (tail d hd)
  · intro k hk
    rw [signed_slot _ (packed_bound hd span s) _ (by omega)]
    have h := charge_local d m n x s (point k) (point_range k)
    rw [idx_point] at h
    exact h
  · intro k hk
    apply after_support
    · simp only [point]; omega
    · simp only [point]; omega

theorem exact_from_tables (ends : GoodE cache) (steps : GoodA cache)
    (right : GoodR cache) (back : GoodV cache) {d m n : ℕ} (hd : central d m n) :
    ExactFast d m n := by
  intro x s hx
  rw [laneWord,front_result ends steps right hd.1 hd.2.1 hd.2.2.1 hx,
      backword_eq back hd.1 hd.2.2.1,large_eq]
  exact ((total_linear basis).add _ _).symm

end EdenQuad.Raw
#print axioms EdenQuad.Raw.front_result
#print axioms EdenQuad.Raw.exact_from_tables
