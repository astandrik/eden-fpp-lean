import Q7TCashLaw
import Q7TCashJob

/-! The lower endpoint of each lane is tested with its sign bit.
All magnitudes are checked independently before the packed test is used. -/
noncomputable section
namespace EdenQuad.Cash
open Paid Packet
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000

def read (k : Bool) (s : Fin 4) (p : Pt) (i : ℕ) : ℤ :=
  code k s p.2 (p.1 - ((i:ℤ)-50))

theorem series_strip (k : Bool) (s : Fin 4) (p : Pt) (h : p.1 ≤ 22) :
    strip k s p = series 101 (read k s p) := by
  rw [strip,slice_series]
  congr 1
  funext i
  simp only [read,code]
  rw [show (22-p.1).toNat+i = (72-(p.1-((i:ℤ)-50))).toNat by omega]

def net (u : Msk) (s : Fin 4) (p : Pt) (i : ℕ) : ℤ :=
  score01 (table01 u (some p)) (fun q ↦ read false s q i) +
    (den01:ℤ) * (betaNumer-read true s p i)

theorem span (u : Msk) (p : Pt) (h : p.1 ≤ 13) :
    ∀ q ∈ table01 u (some p), -2 ≤ q.2.1 ∧ q.2.1 ≤ 22 := by
  intro q hq
  have y := Join.span u p.1 p.2 q hq
  omega

theorem amount_eq (u : Msk) (s : Fin 4) (p : Pt) (h : p.1 ≤ 13) :
    amount u s p = series 101 (net u s p) := by
  unfold amount net
  rw [Packet.plus,Packet.scale,Packet.minus,Packet.const,← series_strip _ _ _ (by omega)]
  congr 1
  rw [Packet.action]
  refine Join.score_eq _ _ _ fun q hq ↦ series_strip _ _ _ (span u p h q hq).2

theorem field_bound (k : Bool) (s : Fin 4) (p : Pt) (i : ℕ)
    (l : -22 ≤ p.1) (h : p.1 ≤ 22) (hi : i < 101) :
    0 ≤ read k s p i ∧ read k s p i ≤ denom := by
  have a := fields k s p.2 (p.1-((i:ℤ)-50)) (by omega) (by omega)
  exact ⟨a.1,a.2.1⟩

theorem score_bound (r : Row01) (f : Pt → ℤ)
    (h : ∀ q ∈ r, 0 ≤ f q.2 ∧ f q.2 ≤ denom) :
    0 ≤ score01 r f ∧ score01 r f ≤ mass01 r * denom := by
  induction r with
  | nil => simp [score01,mass01]
  | cons p r ih =>
    have a := h p (List.mem_cons_self ..)
    have b := ih fun q hq ↦ h q (List.mem_cons_of_mem _ hq)
    have pos : (0:ℤ) ≤ p.1 := Int.natCast_nonneg _
    rw [show mass01 (p::r) = p.1 + mass01 r by simp [mass01,score01],
      score01,add_mul]
    exact ⟨add_nonneg (mul_nonneg pos a.1) b.1,
      add_le_add (mul_le_mul_of_nonneg_left a.2 pos) b.2⟩

theorem exact_room (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (i : ℕ) (hi : i < 101) : |net u s p i| ≤ (den01:ℤ)*denom := by
  have r := score_bound (table01 u (some p)) (fun q ↦ read false s q i)
    (fun q hq ↦ field_bound _ _ _ _ (by have := (span u p h q hq).1; omega) (span u p h q hq).2 hi)
  rw [(table01_safe u _).1] at r
  have t := field_bound true s p i (by omega) (by omega) hi
  have d : 0 ≤ (den01:ℤ) := Int.natCast_nonneg _
  rw [abs_le]
  unfold net betaNumer
  constructor
  · linarith only [r.1,mul_le_mul_of_nonneg_left t.2 d]
  · linarith only [r.2,mul_nonneg d t.1]

end EdenQuad.Cash
#print axioms EdenQuad.Cash.exact_room
