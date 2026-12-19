import WallLower
import RectBound

/-! From the entire west half of a finite rectangle to an entire vertical line.
Only the goal of the finite race changes. Each unordered edge keeps its own clock.
The list comparison and the one-step expectation follow the open-wall argument
in RectExact, WallValue and WallLower of the v5 proof. -/
open MeasureTheory OAI.PlanarFPP EdenRect EdenWall EdenRace
noncomputable section
namespace EdenPlane
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

variable {T L : ℕ} {A B : Finset Vertex}

def plane (T L : ℕ) : EdenRace.Graph Vertex (Chord T) :=
  { diagram T with goal := fun p => (L : ℤ) ≤ p.1 }

def mean (T L : ℕ) (A : Finset Vertex) :=
  ∫ w, (plane T L).time (↑A) w ∂EdenTensor.law (Chord T)

def crossing (T L : ℕ) := mean T L (sites T (flat T))

theorem reaches {p : Finset (Chord T)} {x : Vertex} (len : L ≤ 2*T)
    (r : (diagram T).Reach p x) : (plane T L).Reach p x := by
  induction r with
  | @target v h =>
    change v = far T at h
    subst v
    exact .target (show (L : ℤ) ≤ 2*(T : ℤ) by omega)
  | step hi ha _ ih => exact .step hi ha ih

theorem avail (len : L ≤ 2*T) (orig : 0 ∈ A) :
    ∃ p, (plane T L).route (↑A) p := by
  obtain ⟨p,x,hx,hr⟩ := available (L := T) orig
  exact ⟨p,x,hx,reaches len hr⟩

theorem antitone (len : L ≤ 2*T) (ha : (0:Vertex) ∈ A) (ab : A ⊆ B) :
    mean T L B ≤ mean T L A := by
  have ia := avail len ha
  have ib := avail len (ab ha)
  apply integral_mono (time_int ib) (time_int ia)
  intro w
  apply EdenRace.Graph.le_time ia
  rintro p ⟨v,hv,hr⟩
  exact EdenRace.Graph.time_le _ (show (plane T L).route (↑B) p from ⟨v,ab hv,hr⟩)

theorem equation (len : L ≤ 2*T) (orig : 0 ∈ A) (miss : ∀ v ∈ A, v.1 < (L : ℤ)) :
    mean T L A = (1 + ∑ i ∈ boundaryEdges T A, mean T L (expand A i)) /
      (boundaryEdges T A).card := by
  have farMiss : far T ∉ A := by
    intro hf
    have bad := miss (far T) hf
    simp only [far] at bad
    omega
  have front := full_front farMiss
  have ok : (plane T L).Front (↑A) (boundaryEdges T A) :=
    ⟨fun x hx => not_le.mpr (miss x hx),front.active,front.outer⟩
  have start := avail len orig
  have next (e : Chord T) : ∃ p, (plane T L).route (↑(expand A e)) p :=
    avail len (expand_sub orig)
  exact average_step _ (active_some orig farMiss) ((plane T L).time ↑A)
    (fun e => (plane T L).time (↑(expand A e))) (EdenRace.Graph.time_meas ..)
    (time_int start) (EdenRace.Graph.time_nonneg start)
    (fun e _ => time_int (next e)) (fun e _ => EdenRace.Graph.time_nonneg (next e))
    (fun e he _ ht w hw => EdenRace.Graph.shift_time ok start (next e)
      he (expanded he) ht w hw)

theorem progress (hT : 0 < T) (len : L ≤ 2*T) {r : ℝ} (hr : 0 < r)
    {F : List ℤ → ℝ}
    (finish : ∀ hs : List ℤ, ∀ j ∈ hs, (j:ℝ) ≤ F hs)
    (speed : ∀ hs, fits T hs → drift F hs ≤ r)
    (k : ℕ) (hs : List ℤ) (h : fits T hs)
    (fuel : (nodes T).card ≤ (sites T hs).card + k) :
    (L : ℝ) - F hs ≤ r * mean T L (sites T hs) := by
  induction k generalizing hs with
  | zero =>
    have hit := exhausted h (by simpa using fuel)
    have fv := finish hs _ hit
    push_cast at fv
    have aux : (L:ℝ) ≤ 2*(T:ℝ) := by exact_mod_cast len
    exact le_trans (sub_nonpos.mpr (aux.trans fv))
      (mul_nonneg hr.le (integral_nonneg (EdenRace.Graph.time_nonneg (avail len (origin h)))))
  | succ k ih =>
    by_cases hit : ∃ j ∈ hs, (L:ℤ) ≤ j
    · obtain ⟨j,hj,hge⟩ := hit
      have low : (L:ℝ) ≤ (j:ℝ) := by exact_mod_cast hge
      exact le_trans (sub_nonpos.mpr (low.trans (finish hs j hj)))
        (mul_nonneg hr.le (integral_nonneg (EdenRace.Graph.time_nonneg (avail len (origin h)))))
    have lt (j : ℤ) (hj : j ∈ hs) : j < (L:ℤ) :=
      lt_of_not_ge fun he => hit ⟨j,hj,he⟩
    have hp : pending T hs := by
      intro j hj
      specialize lt j hj
      omega
    have miss : ∀ v ∈ sites T hs, v.1 < (L:ℤ) := by
      intro v hv
      obtain ⟨hn,hh⟩ := mem_sites.mp hv
      obtain ⟨_,_,hy,hz⟩ := mem_nodes.mp hn
      exact hh.trans_lt (lt _ (height_mem h.1 hy hz))
    have pos : 0 < ((boundaryEdges T (sites T hs)).card : ℝ) := by
      exact_mod_cast Finset.card_pos.mpr (active_some (origin h) (miss_point h hp))
    have a := speed hs h
    rw [← drift_sum hT h] at a
    have b : (∑ e ∈ boundaryEdges T (sites T hs),
        ((L:ℝ) - F (after T hs e.val))) ≤
        ∑ e ∈ boundaryEdges T (sites T hs), r * mean T L (expand (sites T hs) e) := by
      apply Finset.sum_le_sum
      intro e he
      have inc := less_fuel h hp he
      obtain ⟨next,sub⟩ := step_ok h hp he
      exact (ih _ next (by omega)).trans (mul_le_mul_of_nonneg_left
        (antitone len (expand_sub (origin h)) sub) hr.le)
    rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul] at a
    rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum] at b
    rw [equation len (origin h) miss,← mul_div_assoc,le_div_iff₀ pos]
    linarith only [a,b]

theorem price_bound (hT : 0 < T) (len : L ≤ 2*T) {v η B : ℝ} {F : List ℤ → ℝ}
    (hr : 0 < v + ((2*(T:ℝ)+2)*η)/4)
    (initial : F (List.replicate (2*T+1) 0) ≤ B)
    (finish : ∀ hs : List ℤ, ∀ j ∈ hs, (j:ℝ) ≤ F hs)
    (speed : ∀ hs : List ℤ, hs ≠ [] →
      4 * drift F hs ≤ 4*v + ((hs.length:ℝ)+1)*η) :
    ((L:ℝ)-B)/(v+(2*(T:ℝ)+2)*η/4) ≤ crossing T L := by
  have rate (hs : List ℤ) (h : fits T hs) : drift F hs ≤ v + (2*(T:ℝ)+2)*η/4 := by
    have e := speed hs (by intro he; have bad := h.1; simp [he] at bad)
    rw [h.1] at e
    push_cast at e
    linarith only [e]
  rw [div_le_iff₀ hr, mul_comm (crossing T L)]
  exact (sub_le_sub_left initial _).trans
    (progress hT len hr finish rate (nodes T).card _ (flat_fits T) (by omega))

end EdenPlane
#print axioms EdenPlane.price_bound
