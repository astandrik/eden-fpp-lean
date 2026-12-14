import UpperTable
import Reduction

/-! A direct row checker. There is no global dense transition matrix and no
real-valued input. A true result entails the original hypotheses for that data. -/
namespace EdenVerify
open EdenUpper EdenFinal EdenLower.IntScan EdenAxis OAI.PlanarFPP

/-- Only one small interval needs to be materialized at a time. -/
def batch {n : ℕ} (p : Fin n → Bool) (start len : ℕ) :=
  (List.range' start len).all fun i ↦ if hi : i < n then p ⟨i,hi⟩ else true

def blocks {n : ℕ} (p : Fin n → Bool) :=
  (List.range ((n+4095)/4096)).all fun i ↦ batch p (4096*i) 4096

theorem blocks_ok {n : ℕ} {p : Fin n → Bool} (h : blocks p = true)
    (j : Fin n) : p j = true := by
  have b := List.all_eq_true.mp h (j.val / 4096) (List.mem_range.mpr (by omega))
  unfold batch at b
  have v := List.all_eq_true.mp b j.val (List.mem_range'_1.mpr (by omega))
  simpa only [dif_pos j.isLt] using v

variable {σ S : Type}

def edgeCheck (R : σ → Record σ S) (start : S → σ) (i : σ)
    (e : Fin (R i).size.val) : Bool :=
  match (R i).tag e with
  | .inl j => decide ((R j).rank.val < (R i).rank.val) &&
      decide (∀ b ∈ (R j).sites, rebase 0 ((R i).frame e) b = ((R i).slot e).target ∨
        ∃ c ∈ (R i).sites, rebase 0 ((R i).frame e) b = addr c)
  | .inr s =>
      decide (∀ b ∈ (R (start s)).sites, rebase 1 ((R i).frame e) b = ((R i).slot e).target ∨
        ∃ c ∈ (R i).sites, rebase 1 ((R i).frame e) b = addr c)

def rowCheck (R : σ → Record σ S) (start : S → σ) (i : σ) :=
  decide (∃ b ∈ (R i).sites, b.1 = 0) &&
  decide (0 < (R i).size.val) &&
  decide (∀ e, ((R i).slot e).site ∈ (R i).sites) &&
  decide (∀ e d, (R i).slot e = (R i).slot d → e = d) &&
  decide (∀ e, edgeCheck R start i e = true)

theorem row_ok (R : σ → Record σ S) (start : S → σ) (seed : S)
    (init : ∀ b ∈ (R (start seed)).sites, b.2 = 0)
    (ok : ∀ i, rowCheck R start i = true) : Checked R start seed := by
  simp only [rowCheck, Bool.and_eq_true, decide_eq_true_eq] at ok
  refine ⟨init,fun i ↦ (ok i).1.1.1.1,fun i ↦ (ok i).1.1.1.2,fun i ↦ (ok i).1.1.2,
    fun i _ _ ↦ (ok i).1.2 _ _,?_⟩
  intro i e
  have h := (ok i).2 e
  unfold edgeCheck at h
  cases he : (R i).tag e <;> rw [he] at h <;>
    simpa only [Bool.and_eq_true,decide_eq_true_eq,Sum.elim_inl,Sum.elim_inr,sends] using h

/-- Cost, including all fills and all parallel arrows. -/
def priceCheck (r : Record σ S) (V : S → ℤ) (W : σ → ℤ) (price : ℤ) : Bool :=
  let err := (r.size.val:ℤ)*price - (10^9 + ∑ e, Sum.elim W V (r.tag e))
  let adv := ∑ e, Sum.elim (fun _ ↦ (0:ℤ)) (fun _ ↦ 1) (r.tag e)
  decide (0 ≤ err ∧ err ≤ adv * 33)

abbrev Full := Cells → Record Cells Starts13

def upperCheck (R : Full) (V : Starts13 → ℤ) (W : Cells → ℤ) : Bool :=
  decide (∀ b ∈ (R (start13 seed13)).sites, b.2 = 0) &&
  blocks (fun i ↦ rowCheck R start13 i && priceCheck (R i) V W (W i)) &&
  blocks (fun s ↦ decide (434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314))

theorem upper_sound (R : Full) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (good : upperCheck R V W = true) :
    ∃ T : EdenInternal.Counts Cells Starts13,
      (∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33) ∧
      (∀ s, 434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314) ∧
      FiniteBlockComparison (strategy T) := by
  simp only [upperCheck,Bool.and_eq_true,decide_eq_true_eq] at good
  have each (i : Cells) : rowCheck R start13 i = true ∧ priceCheck (R i) V W (W i) = true := by
    simpa only [Bool.and_eq_true] using blocks_ok good.1.2 i
  have check := row_ok R start13 seed13 good.1.1 (fun i ↦ (each i).1)
  refine ⟨check.counts,?_,?_,check.chart.lift.comparison⟩
  · intro i
    rw [check.slack,check.advance]
    exact of_decide_eq_true (each i).2
  · intro s
    exact of_decide_eq_true (blocks_ok good.2 s)

theorem strict_of_checks (g f R : ITables) (U : Full) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (lo : checkAll g f R = true) (hi : upperCheck U V W = true) :
    1153/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 := by
  obtain ⟨T,sl,b,cmp⟩ := upper_sound U V W hi
  exact strict_of_scan _ _ _ _ (scan_of_check g f R lo) (EdenLower.mirror_even _)
    (EdenResult.geometry _ _ _) T V W sl b cmp

end EdenVerify
#check EdenVerify.strict_of_checks
#print axioms EdenVerify.blocks_ok
#print axioms EdenVerify.row_ok
#print axioms EdenVerify.upper_sound
#print axioms EdenVerify.strict_of_checks
