import TrCashLaw
import TrPay0
import TrPay1
import TrPay2

/-! The lower endpoint of each lane is tested with its sign bit.
All magnitudes are checked independently before the packed test is used. -/
noncomputable section
namespace EdenTri.Cash
open Paid Packet
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000

theorem covers (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    test u s p = true := by
  rcases p with ⟨y,t⟩
  change -12 ≤ y at l
  change y ≤ 13 at h
  let k : Fin 26 := ⟨(y+12).toNat,by omega⟩
  have h0 : (k.val:ℤ)-12=y := by dsimp [k];omega
  rw [← h0]
  fin_cases u
  · exact tests0 k s t
  · exact tests1 k s t
  · exact tests2 k s t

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

theorem magnitude (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (i : ℕ) (hi : i < 101) : |net u s p i| < (2:ℤ)^1535 := by
  have r := score_bound (table01 u (some p)) (fun q ↦ read false s q i)
    (fun q hq ↦ field_bound _ _ _ _ (by have := (span u p h q hq).1; omega) (span u p h q hq).2 hi)
  rw [(table01_safe u _).1] at r
  have t := field_bound true s p i (by omega) (by omega) hi
  have d : 0 ≤ (den01:ℤ) := Int.natCast_nonneg _
  have b := mul_nonneg d beta_data.1.le
  refine lt_of_le_of_lt ?_ room
  rw [abs_le]
  unfold net
  constructor
  · linarith only [r.1,mul_le_mul_of_nonneg_left t.2 d,b]
  · linarith only [r.2,mul_nonneg d t.1]

theorem decoded (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13) :
    ∀ i < 101, 0 ≤ net u s p i := by
  have z := covers u s p l h
  rw [test,amount_eq u s p h] at z
  exact series_nonneg _ (magnitude u s p l h) z

theorem at_probe (u : Msk) (s : Fin 4) (p : Pt) (l : -12 ≤ p.1) (h : p.1 ≤ 13)
    (x : ℤ) (lo : -50 ≤ x) (hi : x ≤ 50) :
    lookup true (some (x,s)) (some p) ≤
      act (lift u 0 (some p)) (lookup false (some (x,s))) + beta := by
  let i : ℕ := (x+50).toNat
  have h0 : (i:ℤ)-50 = x := by dsimp [i];omega
  have n := decoded u s p l h i (by dsimp [i];omega)
  have key (q : Pt) (a : -22 ≤ q.1) (b : q.1 ≤ 22) (k : Bool) :
      lookup k (some (x,s)) (some q) * denom = (read k s q i : ℝ) := by
    simp only [lookup,read,h0]
    rw [inside _ _ _ _ (by omega) (by omega),tab,div_mul_cancel₀ _ dp.ne']
  have eq (r : Row01) (w : ∀ q ∈ r, -2 ≤ q.2.1 ∧ q.2.1 ≤ 22) :
      act (weights01 r) (lookup false (some (x,s))) * ((denom:ℝ)*den01) =
      (score01 r (fun q ↦ read false s q i):ℝ) := by
    induction r with
    | nil => simp [act,weights01,score01]
    | cons y r ih =>
      have a := w y (List.mem_cons_self ..)
      have b := ih fun q hq ↦ w q (List.mem_cons_of_mem _ hq)
      simp only [act,weights01,List.map_cons,List.sum_cons] at b ⊢
      rw [add_mul,b,score01,Int.cast_add,Int.cast_mul,Int.cast_natCast]
      congr 1
      rw [← mul_assoc,mul_assoc _ (lookup _ _ _) _,key y.2 (by omega) a.2 false,
          div_mul_eq_mul_div,div_mul_cancel₀ _ den01_real_pos.ne']
  apply le_of_mul_le_mul_right _ (mul_pos dp den01_real_pos)
  rw [lift,raw01_zero,add_mul,eq _ (span u p h),← mul_assoc,
      key p (by omega) (by omega) true,← mul_assoc,beta_eq]
  have z : (0:ℝ) ≤ (net u s p i:ℝ) := by exact_mod_cast n
  simp only [net,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_natCast] at z
  linarith only [z]

end EdenTri.Cash
#print axioms EdenTri.Cash.at_probe
#print axioms EdenTri.Cash.decoded
