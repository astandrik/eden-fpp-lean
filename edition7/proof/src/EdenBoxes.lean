import EdenTurn

/-! At each square exit remember only the face and a subinterval of it.
The next center moves by at most dR. The walk may start anywhere in the
central square of radius R and may leave the next center to either side. -/
open MeasureTheory OAI.PlanarFPP EdenRect EdenAxis EdenGammaPaths
noncomputable section
namespace EdenBoxes
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {R d k : ℕ}

abbrev Mark (d : ℕ) := Bool × Bool × Fin (d+1)
abbrev Plan (d k : ℕ) := Fin k → Mark d

def tangent (R : ℕ) (i : Fin (d+1)) : ℤ :=
  ((i.val * (2*R) : ℕ) : ℤ) - ((d*R : ℕ) : ℤ)

def offset (R : ℕ) (m : Mark d) : Vertex :=
  let u := if m.2.1 then -((d*R : ℕ) : ℤ) else ((d*R : ℕ) : ℤ)
  let v := tangent R m.2.2
  if m.1 then (v,u) else (u,v)

def frame (R : ℕ) (x : Vertex) (m : Mark d) : Frame :=
  ⟨x,(-(R:ℤ),0),m.1,m.2.1⟩

theorem locate {s b : ℕ} (d : ℕ) (h : s ≤ (d+1)*b) :
    ∃ i : Fin (d+1), i.val*b ≤ s ∧ s ≤ i.val*b+b := by
  induction d with
  | zero =>
    refine ⟨0,?_⟩
    simpa using h
  | succ d ih =>
    by_cases h0 : s ≤ (d+1)*b
    · obtain ⟨i,lo,hi⟩ := ih h0
      exact ⟨i.castSucc,lo,hi⟩
    · rw [Nat.succ_mul] at h
      exact ⟨Fin.last (d+1), (lt_of_not_ge h0).le,h⟩

theorem cover {t : ℤ} (ht : -((d*R+R:ℕ):ℤ) ≤ t ∧ t ≤ ((d*R+R:ℕ):ℤ)) :
    ∃ i : Fin (d+1), tangent R i - R ≤ t ∧ t ≤ tangent R i + R := by
  have span : (d+1)*(2*R) = 2*(d*R+R) := by ring
  obtain ⟨i,lo,hi⟩ := locate (s := (t+((d*R+R:ℕ):ℤ)).toNat)
    (b := 2*R) d (by rw [span]; omega)
  refine ⟨i,?_⟩
  unfold tangent
  omega

theorem step_box (R : ℕ) (m : Mark d) : offset R m ∈ box (d*R) := by
  have lim : m.2.2.val*(2*R) ≤ 2*(d*R) := by
    rw [show 2*(d*R) = d*(2*R) by ring]
    exact Nat.mul_le_mul_right _ (Nat.le_of_lt_succ m.2.2.isLt)
  rw [box_mem,offset]
  simp only [tangent]
  split <;> split <;> omega

theorem frame_start {x p : Vertex} (hp : Inside R x p) (m : Mark d) :
    ((frame R x m).loc p).1 ≤ 0 := by
  rcases m with ⟨b,a,i⟩
  cases b <;> cases a <;> simp [frame,Frame.loc,Frame.sign,Inside] at hp ⊢ <;> omega

theorem choose_mark (len : 0 < d*R) (x : Vertex) (v : Exit (d*R+R)) :
    ∃ m : Mark d, Inside R (x + offset R m) (x + v.val) ∧
      ((d*R:ℕ):ℤ) ≤ ((frame R x m).loc (x + v.val)).1 := by
  have hv := box_mem.mp (Finset.mem_sdiff.mp v.property).1
  obtain ⟨i,hi⟩ := cover (d := d) (R := R) hv.1
  obtain ⟨j,hj⟩ := cover (d := d) (R := R) hv.2
  rcases exit_of_mem (by omega) v with h|h|h|h
  · refine ⟨(false,false,j),?_⟩
    simp only [Inside,offset,frame,Frame.loc,Frame.sign,Bool.false_eq_true,ite_false,
      Prod.fst_add,Prod.snd_add]
    omega
  · refine ⟨(false,true,j),?_⟩
    simp only [Inside,offset,frame,Frame.loc,Frame.sign,Bool.false_eq_true,ite_false,ite_true,
      Prod.fst_add,Prod.snd_add]
    omega
  · refine ⟨(true,false,i),?_⟩
    simp only [Inside,offset,frame,Frame.loc,Frame.sign,Bool.false_eq_true,ite_false,ite_true,
      Prod.fst_add,Prod.snd_add]
    omega
  · refine ⟨(true,true,i),?_⟩
    simp only [Inside,offset,frame,Frame.loc,Frame.sign,ite_true,Prod.fst_add,Prod.snd_add]
    omega

def score (R d : ℕ) (x : Vertex) : (k : ℕ) → Plan d k → Sample → ℝ
  | 0, _, _ => 0
  | k+1, f, w =>
    EdenPlane.phase (d*R+R) (d*R) (frame R x (f 0)) w +
      score R d (x + offset R (f 0)) k (fun i => f i.succ) w

theorem score_mean (R d k : ℕ) (x : Vertex) (f : Plan d k) :
    Integrable (score R d x k f) law ∧
    (∫ w, score R d x k f w ∂law) = (k : ℝ) * EdenPlane.crossing (d*R+R) (d*R) := by
  induction k generalizing x with
  | zero =>
    have hs : score R d x 0 f = fun _ => 0 := rfl
    rw [hs]
    exact ⟨integrable_const _, by simp⟩
  | succ k ih =>
    obtain ⟨hi,hk⟩ := ih (x + offset R (f 0)) (fun i => f i.succ)
    have h1 := EdenPlane.phase_int (L := d*R) (T := d*R+R) (by omega) (frame R x (f 0))
    refine ⟨h1.add hi,?_⟩
    simp only [score]
    rw [integral_add h1 hi,EdenPlane.phase_mean,hk,Nat.cast_succ,add_mul,one_mul,add_comm]

theorem plan_exists (len : 0 < d*R) (k : ℕ) (x p : Vertex) (ds : List Step)
    (hp : Inside R x p) (hf : Away (k*(d*R)+R) x (p+displacement ds)) :
    ∃ f, ∀ w, score R d x k f w ≤ pathCost (weights w) p ds := by
  induction k generalizing x p ds with
  | zero => exact ⟨Fin.elim0,fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩
  | succ k ih =>
    rw [Nat.succ_mul] at hf
    have hfar : Away (d*R+R) x (p+displacement ds) := by
      unfold Away at hf ⊢
      omega
    have hint : ¬Away (d*R+R) x p := by
      unfold Away
      unfold Inside at hp
      omega
    obtain ⟨v,a,b,rfl,hv⟩ := cut (by omega) x p ds hint hfar
    obtain ⟨m,hm,endpt⟩ := choose_mark len x v
    rw [displacement_append,← add_assoc,hv.1] at hf
    have hrest : Away (k*(d*R)+R) (x + offset R m) (x+v.val+displacement b) := by
      have hx := box_mem.mp (step_box R m)
      unfold Away at hf ⊢
      simp only [Prod.fst_add, Prod.snd_add] at hf ⊢
      omega
    obtain ⟨g,hg⟩ := ih _ _ b hm hrest
    refine ⟨Fin.cons m g, fun w => ?_⟩
    simp only [score, Fin.cons_zero, Fin.cons_succ,pathCost_append,hv.1]
    exact add_le_add (EdenPlane.phase_le (r := frame R x m) len
      (by simp [frame]) (frame_start hp m) endpt hv w) (hg w)

theorem plan_count (d k : ℕ) : Fintype.card (Plan d k) = (4*(d+1))^k := by
  simp only [Plan,Mark,Fintype.card_fun,Fintype.card_fin,Fintype.card_prod,Fintype.card_bool]
  rw [← mul_assoc]
  rfl

end EdenBoxes
#print axioms EdenBoxes.score_mean
#print axioms EdenBoxes.plan_exists
#print axioms EdenBoxes.plan_count
