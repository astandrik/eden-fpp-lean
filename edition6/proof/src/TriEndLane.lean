import TriEndRaw0
import TriEndRaw1
import TriEndRaw2
import TriEndAll0
import TriEndAll1
import TriEndAll2

/-! Recover every per-anchor integer inequality from the 82 packed lanes.
Choose the bias large enough to cover both signs without changing any
of the three profile masses. -/
noncomputable section
namespace EdenTri.EndPrice
open Paid Clip Packet
set_option autoImplicit false
set_option maxHeartbeats 650000
set_option maxRecDepth 20000
set_option exponentiation.threshold 300000

theorem digit_cert (m : Msk) (s : Fin 4) (x : ℤ) (lo : -51 ≤ x) (hi : x ≤ 53) :
    cell m s x = true := by
  let i : Fin 105 := ⟨(x+51).toNat,by omega⟩
  have eq : (i.val:ℤ)-51=x := by dsimp [i]; omega
  have h : ok m s x = true := by
    rw [← eq]
    fin_cases m
    · exact raw0 i s
    · exact raw1 i s
    · exact raw2 i s
  rw [ok,decide_eq_true_eq] at h
  rw [read_eq] at h
  rw [cell,decide_eq_true_eq]
  exact h

theorem digit_value (m : Msk) (s : Fin 4) (x : ℤ) (lo : -51 ≤ x) (hi : x ≤ 53) :
    0 ≤ per m s x ∧ per m s x ≤ 2*offset ∧
    per m s x = offset - edgeInt01 (plain m) (some (x,s)) none := by
  have h := digit_cert m s x lo hi
  rw [cell,decide_eq_true_eq] at h
  exact ⟨Int.natCast_nonneg _,h⟩

theorem passed (m u : Msk) (d : ℤ) (s : Fin 4) (lo : -12 ≤ d) (hi : d ≤ 13) :
    accepts m u d s = true := by
  let i : Fin 26 := ⟨(d+12).toNat,by omega⟩
  have eq : (i.val:ℤ)-12=d := by dsimp [i]; omega
  rw [← eq]
  fin_cases m
  · exact profile0 i u s
  · exact profile1 i u s
  · exact profile2 i u s

theorem relative_support (u : Msk) (d : ℤ) (s : Fin 4) (q : ℕ × Pt)
    (h : q ∈ table01 u (some (d,s))) :
    -14 ≤ q.2.1 - max d 0 ∧ q.2.1 - max d 0 ≤ 9 := by
  by_cases high : 12 < d
  · have p := Join.high_span u d s high q h
    omega
  have p := Join.span u d s q h
  omega

def level (d : ℤ) (k : ℕ) (p : Pt) : ℤ := ((k:ℤ)-37-max d 0)+p.1

theorem level_bounds (u : Msk) (d : ℤ) (s : Fin 4) (q : ℕ × Pt)
    (h : q ∈ table01 u (some (d,s))) (i : ℕ) (lt : i < 82) :
    -51 ≤ level d i q.2 ∧ level d i q.2 ≤ 53 := by
  have t := relative_support u d s q h
  unfold level
  omega

theorem strip_eq (m : Msk) (d : ℤ) (p : Pt) (h : -14 ≤ p.1-max d 0) :
    strip m d p = series 82 (fun k ↦ per m p.2 (level d k p)) := by
  rw [strip,slice_series]
  congr 1
  funext k
  rw [per,level,show (p.1-max d 0+14).toNat+k =
    (((k:ℤ)-37-max d 0)+p.1+51).toNat by omega]

def net (m u : Msk) (d : ℤ) (s : Fin 4) (k : ℕ) : ℤ :=
  score01 (table01 u (some (d,s))) (fun q ↦ per m q.2 (level d k q)) -
    den01 * (offset-payer)

theorem amount_net (m u : Msk) (d : ℤ) (s : Fin 4) :
    amount m u d s = series 82 (net m u d s) := by
  unfold amount net
  rw [minus,Packet.const,action 82 _ (fun q k ↦ per m q.2 (level d k q))]
  have tie : score01 (table01 u (some (d,s))) (strip m d) =
      score01 (table01 u (some (d,s))) (fun q ↦ series 82
        (fun k ↦ per m q.2 (level d k q))) :=
    Join.score_eq _ _ _ fun q h ↦ strip_eq _ _ _ (relative_support u d s q h).1
  exact congrArg (fun y : ℤ ↦ y - den01 * (offset-payer) * repeated 82) tie

theorem score_positive (w : Row01) (f : Pt → ℤ)
    (h : ∀ q ∈ w, 0 ≤ f q.2 ∧ f q.2 ≤ 2*offset) :
    0 ≤ score01 w f ∧ score01 w f ≤ mass01 w * (2*offset) := by
  induction w with
  | nil => simp [score01,mass01]
  | cons p w ih =>
    have a := h p (List.mem_cons_self ..)
    have b := ih fun q hq ↦ h q (List.mem_cons_of_mem _ hq)
    have pos : (0:ℤ) ≤ p.1 := Int.natCast_nonneg _
    rw [show mass01 (p::w) = p.1 + mass01 w by simp [mass01,score01],
      score01,add_mul]
    exact ⟨add_nonneg (mul_nonneg pos a.1) b.1,
      add_le_add (mul_le_mul_of_nonneg_left a.2 pos) b.2⟩

theorem coefficient (m u : Msk) (d : ℤ) (s : Fin 4) (k : ℕ) (lt : k<82) :
    |net m u d s k| < (2:ℤ)^1535 := by
  have b := score_positive (table01 u (some (d,s))) (fun q ↦ per m q.2 (level d k q)) (by
    intro q h
    obtain ⟨l,r⟩ := level_bounds u d s q h k lt
    obtain ⟨ok,v,_⟩ := digit_value m q.2.2 _ l r
    exact ⟨ok,v⟩)
  rw [(table01_safe u _).1] at b
  have lo : (den01:ℤ)*(offset-payer) < 2^1535 := by decide +kernel
  have hi : (den01:ℤ)*(2*offset) - den01 * (offset-payer) < 2^1535 := by decide +kernel
  unfold net
  rw [abs_lt]
  exact ⟨by linarith only [lo,b.1],(sub_le_sub_right b.2 _).trans_lt hi⟩

theorem sign (m u : Msk) (d : ℤ) (s : Fin 4) (lo : -12 ≤ d) (hi : d ≤ 13) :
    ∀ k < 82, 0 ≤ net m u d s k := by
  have test := passed m u d s lo hi
  rw [accepts,amount_net] at test
  exact series_nonneg _ (coefficient m u d s) test

end EdenTri.EndPrice
#print axioms EdenTri.EndPrice.digit_cert
#print axioms EdenTri.EndPrice.passed
#print axioms EdenTri.EndPrice.coefficient
#print axioms EdenTri.EndPrice.sign
