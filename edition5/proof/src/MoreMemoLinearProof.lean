import MoreMemoBridge
import MoreMemoLinear
namespace Memo897
open Arithmetic897 Accelerate897 Finset
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

def finiteRow (xs : List (Int × Int)) (a : Sig) : Int :=
  (xs.map (fun kv => kv.2 * a kv.1)).sum

theorem finite_cons (k : Int × Int) (xs : List (Int × Int)) (a : Sig) :
    finiteRow (k :: xs) a = k.2 * a k.1 + finiteRow xs a := by
  simp [finiteRow]

theorem finite_lin (A : List (List Int)) (ks : List Int) (i : Int) (a : Sig) :
    lin A ks a i = finiteRow (ks.zip (A.getD (ks.idxOf i) [])) a := by
  unfold finiteRow lin
  rw [List.sum_eq_foldl, List.foldl_map]

theorem finite_sum (xs : List (Int × Int)) (s : Finset Int)
    (w : Sig) (f g : Int → Sig) :
    finiteRow xs (fun j => ∑ k ∈ s, w k * (f k j - g k j)) =
      ∑ k ∈ s, w k * (finiteRow xs (f k) - finiteRow xs (g k)) := by
  induction xs with
  | nil => simp [finiteRow]
  | cons x xs ih =>
    simp only [finite_cons]
    rw [ih, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring

theorem site_linear (u : Nat) (i : Int) (s : Finset Int)
    (w : Sig) (f g : Int → Sig) :
    site u (fun j => ∑ k ∈ s, w k * (f k j - g k j)) i =
      ∑ k ∈ s, w k * (site u (f k) i - site u (g k) i) := by
  by_cases low : i < -9
  · simp [site,low]
  by_cases high : i ≥ 21
  · by_cases scalar : i % 3 = 0
    · simp only [site, if_neg low, if_pos high, if_pos scalar, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      ring
    · simp [site,low,high,scalar]
  simp only [site, if_neg low, if_neg high, finite_lin]
  exact finite_sum _ _ _ _ _

theorem twist_site (u : Nat) (f : Sig) (i : Int) :
    site u (twist f) i =
      ∑ k ∈ Ico (1:Int) (1+(8:Nat)), shifts.getD (k-1).toNat 0 *
        (site u (fun j => f (j+3*k)) i - site u (fun j => f (j-3*k)) i) := by
  have h : twist f = fun j =>
      ∑ k ∈ Ico (1:Int) (1+(8:Nat)), shifts.getD (k-1).toNat 0 * (f (j+3*k) - f (j-3*k)) := by
    funext j
    rw [twist,Packed897.tot_span]
  rw [h]
  exact site_linear u i _ (fun k => shifts.getD (k-1).toNat 0)
    (fun k j => f (j+3*k)) (fun k j => f (j-3*k))

theorem twistCost_eq : twistCost = normTerm := by
  funext u f i
  unfold twistCost
  simp only [force_eq, unchanged, siteD_eq, twist_site]
  rw [twist, Packed897.tot_span, ← Finset.sum_sub_distrib, normTerm, Packed897.tot_span]
  refine Finset.sum_congr rfl fun k _ => ?_
  unfold commPart
  ring

theorem evalDelta_eq : evalDelta = increment := by
  unfold evalDelta
  rewrite [siteD_eq]
  rfl

theorem evalHoriz_eq : evalHoriz = horiz := by
  unfold evalHoriz
  rewrite [evalDelta_eq]
  rfl

theorem evalVert_eq : evalVert = vert := by
  unfold evalVert
  rewrite [evalDelta_eq]
  rfl

theorem evalFlux_eq : evalFlux = flux := by
  unfold evalFlux
  rewrite [directX_eq]
  rfl

theorem linearDiff_eq : linearDiff = diffD directX (siteD directK) := by
  rw [diffD_eq]
  unfold linearDiff
  rewrite [evalHoriz_eq, evalVert_eq, evalFlux_eq, twistCost_eq]
  rfl

theorem hitFastD_eq : hitFastD = hitD := by
  unfold hitFastD
  rewrite [evalVert_eq]
  rfl

theorem slabFused_eq : slabFused = slab := by
  unfold slabFused
  rw [linearDiff_eq,hitFastD_eq]
  exact slabShared_eq

theorem slabOnlyFused_eq : slabOnlyFused = slab := by
  unfold slabOnlyFused
  rw [linearDiff_eq]
  exact slabInputs_eq

theorem batchFused_eq : batchFused = batch := congrArg gather slabFused_eq
theorem batchOnlyFused_eq : batchOnlyFused = batch := congrArg gather slabOnlyFused_eq

#print axioms site_linear
#print axioms twistCost_eq
#print axioms slabFused_eq
#print axioms slabOnlyFused_eq
#print axioms batchFused_eq
#print axioms batchOnlyFused_eq
end Memo897
