import TriEndLane
import TrPlan

/-! Unconditional end tests on the easy190 input, with the exact fee. -/
noncomputable section
namespace EdenTri.EndPrice
open Paid Clip
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 20000

theorem score_sub (r : Row01) (f : Pt → ℤ) :
    score01 r (fun p ↦ offset-f p) = mass01 r * offset - score01 r f := by
  induction r with
  | nil => simp [score01,mass01]
  | cons a r ih =>
    rw [show mass01 (a::r) = a.1 + mass01 r by simp [mass01,score01],
      score01,score01,ih]
    ring

theorem readout (m u : Msk) (d : ℤ) (s : Fin 4) (lo : -12 ≤ d) (hi : d ≤ 13)
    (k : ℕ) (lt : k<82) :
    score01 (table01 u (some (d,s))) (fun q ↦
      edgeInt01 (plain m) (some (level d k q,q.2)) none) ≤ (den01:ℤ) * payer := by
  have h := sign m u d s lo hi k lt
  have eq :
      score01 (table01 u (some (d,s))) (fun q ↦ per m q.2 (level d k q)) =
      score01 (table01 u (some (d,s))) (fun q ↦
        offset-edgeInt01 (plain m) (some (level d k q,q.2)) none) := by
    refine Join.score_eq _ _ _ ?_
    intro q hq
    have v := level_bounds u d s q hq k lt
    exact (digit_value _ _ _ v.1 v.2).2.2
  rw [net,eq,score_sub _ (fun q ↦ edgeInt01 (plain m) (some (level d k q,q.2)) none),
    (table01_safe u _).1] at h
  linarith only [h]

theorem threshold : edgeFee * (fd01:ℝ) = payer := by
  norm_num [fd01_eq,payer,edgeFee]

theorem average (m u : Msk) (h x : ℤ) (s : Fin 4)
    (anchors : -37 ≤ max h x ∧ max h x ≤ 44) (window : -12 ≤ x-h ∧ x-h ≤ 13) :
    edgeValue G edge01 (plain m) (some ⟨h,u.val⟩) (some (x,s)) ≤ edgeFee := by
  let d := x-h
  let k := (max h x + 37).toNat
  have lt : k<82 := by dsimp [k]; omega
  have pos (q : Pt) : level d k q = h+q.1 := by unfold level d k; omega
  have rate := readout m u d s window.1 window.2 k lt
  let size := table01 u (some (d,s))
  have eq : G ⟨h,u.val⟩ (some (x,s)) = weights01 (shiftRow01 h size) := by
    have c : cls ⟨h,u.val⟩ = u := class_plain u
    rw [G,c,lift,raw01]
    have arg : shiftAtm01 (-h) (some (x,s)) = some (d,s) := by
      simp [shiftAtm01,d,sub_eq_add_neg,add_comm]
    rw [arg]
  rw [edgeValue,pass,eq,act_shiftRow01]
  apply le_of_mul_le_mul_right _ (mul_pos fd01_pos den01_real_pos)
  rw [act_scaled01 size _ (fun q ↦
    edgeInt01 (plain m) (some (level d k q,q.2)) none) fd01 (by
      intro q
      rw [pos,edge01_eq,div_mul_cancel₀ _ fd01_pos.ne']
      rfl),← mul_assoc,threshold,mul_comm]
  exact_mod_cast rate

theorem ready : EdgeWindow edgeFee := by
  intro m h u x t anchors window _ ok
  exact average ⟨m,by have a := ok.bound; change m≤2 at a; omega⟩
    ⟨u,by have b := ok.side.1; change u≤2 at b; omega⟩ h x t anchors window

theorem empty : edge01 ⟨0,0⟩ none none ≤ edgeFee := by
  change edge01 (plain 0) none none ≤ _
  rw [edge01_eq,cold_eq,div_le_iff₀ fd01_pos,threshold]
  exact_mod_cast upper_empty

theorem ends : EndTests G edge01 edgeFee :=
  end_from_window (by norm_num [edgeFee]) empty ready

end EdenTri.EndPrice
#print axioms EdenTri.EndPrice.readout
#print axioms EdenTri.EndPrice.ready
#check EdenTri.EndPrice.ends
#print axioms EdenTri.EndPrice.ends
