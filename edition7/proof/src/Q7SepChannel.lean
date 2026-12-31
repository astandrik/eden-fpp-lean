import Q7SepMatch
import Q7SepWindow

/-! One of the four marked channels. Scattered weights on a common grid are folded into one integer. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 10000

open Finset

def tap (c : Fin 4) (k : ℕ) (p : Pt) : ℤ :=
  if p.2=c ∧ p.1=(k:ℤ)-14 then 1 else 0

def taps (c : Fin 4) (t k : ℕ) : ℤ := cost t (tap c k)
def channel (c : Fin 4) (t : ℕ) : ℤ :=
  cost t (fun p ↦ if p.2 = c then (1:ℤ) <<< (256*(9-p.1).toNat) else 0)

def filterTag (c : Fin 4) (f : Pt → ℤ) (p : Pt) : ℤ :=
  if p.2=c then f p else 0
def signal (c : Fin 4) (f : Pt → ℤ) (s : ℕ) : ℤ := f ((s:ℤ)-68,c)
def rowStrip (c : Fin 4) (f : Pt → ℤ) := encode 256 131 (signal c f)

def slice (s : ℕ) (w : Signal) (k : ℕ) : ℤ :=
  if 23-k ≤ s ∧ s-(23-k) < 131 then w (s-(23-k)) else 0

theorem cost_eq {t : ℕ} {f g : Pt → ℤ}
    (h : ∀ p ∈ prof t, f p.2 = g p.2) : cost t f = cost t g := by
  apply Join.score_eq
  intro x hx
  obtain ⟨z,e,rfl⟩ := List.mem_map.mp hx
  exact h z e

theorem cost_sum (t : ℕ) (n : ℕ) (f : ℕ → Pt → ℤ) :
    (∑ k ∈ range n, cost t (f k)) = cost t (fun p ↦ ∑ k ∈ range n, f k p) := by
  induction n with
  | zero => simp [cost_zero]
  | succ n ih =>
    simp only [sum_range_succ,ih]
    exact (score_add _ _ _).symm

theorem scatter (c : Fin 4) (t : ℕ) (w : Signal) :
    (∑ k ∈ range 24, taps c t k * w k) =
    cost t (fun p ↦ if p.2=c then w (p.1+14).toNat else 0) := by
  have eq (k : ℕ) : taps c t k * w k = cost t (fun p ↦ tap c k p * w k) :=
    (Join.score_mul _ _ _).symm
  simp only [eq]
  rw [cost_sum t 24 (fun k p ↦ tap c k p * w k)]
  apply cost_eq
  intro p hp
  have h := (profile_bound t).2.1 p hp
  rw [sum_eq_single_of_mem (p.2.1+14).toNat (mem_range.mpr (by omega))]
  · by_cases g : p.2.2 = c
    · rw [tap,if_pos ⟨g,by omega⟩,one_mul,if_pos g]
    rw [tap,if_neg (fun a ↦ g a.1),zero_mul,if_neg g]
  intro k _ neq
  rw [tap,if_neg (by intro u; omega),zero_mul]

theorem channel_eq (c : Fin 4) (t : ℕ) :
    channel c t = ∑ k ∈ range 24, taps c t k * radix^(23-k) := by
  rw [scatter c t (fun k ↦ radix^(23-k))]
  apply cost_eq
  intro p hp
  have h := (profile_bound t).2.1 p hp
  rw [Int.shiftLeft_eq,one_mul,radix,← pow_mul,
    show 23-(p.2.1+14).toNat = (9-p.2.1).toNat by omega]

theorem bank_eq (c : Fin 4) : encode (256*154) 416 (channel c) = bank (taps c) 416 := by
  rw [encode_eq,bank]
  apply sum_congr rfl
  intro i _
  rw [channel_eq,radix,← pow_mul,← pow_mul,Nat.mul_assoc]

theorem layer_matches (c : Fin 4) (f : Pt → ℤ) {b : ℤ} (hb : 0 ≤ b)
    (bound : ∀ p, -68 ≤ p.1 → p.1 ≤ 62 → |f p| ≤ b) :
    Matches (bank (taps c) 416 * rowStrip c f) (K*b)
      (fun t z ↦ push t z (filterTag c f)) := by
  rw [rowStrip,encode_eq]
  refine ⟨_,product (taps c) (signal c f) 416,?_,?_⟩
  · intro i _ t _
    change |∑ k ∈ range 24, taps c t k * slice i (signal c f) k| ≤ _
    rw [scatter]
    apply costBound _ hb
    intro p _
    dsimp only [slice,signal]
    split
    · split
      · apply bound
        all_goals dsimp only;omega
      simpa using hb
    simpa using hb
  intro t _ z l h
  rw [at_shift _ _ _ _ (by omega),scatter c t (fun k ↦ signal c f ((z+54).toNat+k))]
  apply cost_eq
  intro p hp
  have h1 := (profile_bound t).2.1 p hp
  unfold signal filterTag slide
  dsimp only
  rw [show (((z+54).toNat+(p.2.1+14).toNat:ℕ):ℤ)-68 =
    z+p.2.1 by omega]
  split
  · next eq => rw [eq]
  · rfl

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.scatter
#print axioms EdenQuad.GridFee.bank_eq
#print axioms EdenQuad.GridFee.layer_matches
