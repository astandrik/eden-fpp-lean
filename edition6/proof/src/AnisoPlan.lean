import EdenEntropy

/-! An anisotropic central cell inside the same square exit domain. The
longitudinal coordinate may be a little farther than the transverse one
from the current center, so transverse exits certify a longer crossing. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open Real EdenRect
noncomputable section
namespace EdenSkew
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

structure Grid where
  R : ℕ
  a : ℕ
  small : a < 4*R

abbrev Mark := EdenBoxes.Mark 4
abbrev Plan := EdenBoxes.Plan 4

def Grid.L (g : Grid) : ℕ := 4*g.R - g.a
def Grid.T (g : Grid) : ℕ := 4*g.R + g.R
def Grid.pad (g : Grid) : ℕ := g.R + g.a
def Grid.start (g : Grid) : Vertex := (-(g.pad:ℤ),0)

theorem Grid.positive (g : Grid) : 0 < g.L := Nat.sub_pos_of_lt g.small
theorem Grid.split (g : Grid) : g.T = g.L + g.pad := by
  unfold Grid.T Grid.L Grid.pad
  have := g.small
  omega

def Grid.In (g : Grid) (x p : Vertex) : Prop :=
  (x.1 - g.pad ≤ p.1 ∧ p.1 ≤ x.1 + g.pad) ∧
  (x.2 - g.R ≤ p.2 ∧ p.2 ≤ x.2 + g.R)

def Grid.move (g : Grid) (m : Mark) : Vertex :=
  let z := EdenBoxes.offset g.R m
  (max (-(g.L:ℤ)) (min (g.L:ℤ) z.1),z.2)

def Grid.frame (g : Grid) (x : Vertex) (m : Mark) : Frame :=
  ⟨x, (if m.1 then -(g.R:ℤ) else -(g.pad:ℤ),0), m.1, m.2.1⟩

def Grid.distance (g : Grid) (m : Mark) : ℕ :=
  if m.1 then 4*g.R else g.L

def Grid.stage (g : Grid) (m : Mark) : ℝ :=
  EdenPlane.crossing g.T (g.distance m)

theorem Grid.dx (g : Grid) (m : Mark) : (g.move m).1 ≤ g.L := by
  simp only [move]
  omega

theorem Grid.start_in (g : Grid) : g.In g.start 0 := by
  simp only [In,start,Prod.fst_zero,Prod.snd_zero]
  omega

theorem Grid.interior (g : Grid) {x p : Vertex} (h : g.In x p) : ¬Away g.T x p := by
  unfold In at h
  unfold Away
  have he := g.split
  have hp := g.positive
  have hr : g.R ≤ g.pad := Nat.le_add_right .. 
  omega

theorem Grid.valid (g : Grid) (m : Mark) : 0 < g.distance m ∧ g.distance m ≤ 2*g.T := by
  unfold distance
  have := g.positive
  have := g.split
  have h := g.small
  unfold T L at *
  split <;> omega

theorem Grid.first (g : Grid) (m : Mark) (x p : Vertex) (hp : g.In x p) :
    ((g.frame x m).loc p).1 ≤ 0 := by
  rcases m with ⟨b,t,j⟩
  cases b <;> cases t <;> simp [frame,Frame.loc,Frame.sign,In] at hp ⊢ <;> omega

theorem Grid.next (g : Grid) (x : Vertex) (v : Exit g.T) :
    ∃ m : Mark, g.In (x + g.move m) (x+v.val) ∧
      (g.distance m:ℤ) ≤ ((g.frame x m).loc (x+v.val)).1 := by
  obtain ⟨m,good,high⟩ := EdenBoxes.choose_mark (d := 4) (R := g.R)
    (lt_of_le_of_lt (Nat.zero_le g.a) g.small) x v
  have leg := (box_mem.mp (EdenBoxes.step_box g.R m)).1
  refine ⟨m,?_,?_⟩
  · simp only [Inside,Prod.fst_add,Prod.snd_add] at good
    simp only [In,move,Prod.fst_add,Prod.snd_add,pad,L]
    omega
  · rcases m with ⟨b,t,j⟩
    have short := g.small
    cases b <;> cases t <;>
      simp [distance,frame,EdenBoxes.frame,Frame.loc,Frame.sign,L,pad] at high ⊢ <;> omega

def score (g : Grid) (x : Vertex) : (n : ℕ) → Plan n → Sample → ℝ
  | 0, _, _ => 0
  | n+1, f, w =>
    EdenPlane.phase g.T (g.distance (f 0)) (g.frame x (f 0)) w +
      score g (x+g.move (f 0)) n (fun j => f j.succ) w

def expected (g : Grid) : (n : ℕ) → Plan n → ℝ
  | 0, _ => 0
  | n+1, f => g.stage (f 0) + expected g n (fun j => f j.succ)

def progress (g : Grid) : (n : ℕ) → Plan n → ℤ
  | 0, _ => 0
  | n+1, f => (g.move (f 0)).1 + progress g n (fun j => f j.succ)

theorem score_mean (g : Grid) (x : Vertex) (n : ℕ) (f : Plan n) :
    Integrable (score g x n f) law ∧
    (∫ w, score g x n f w ∂law) = expected g n f := by
  induction n generalizing x with
  | zero =>
    have e : score g x 0 f = fun _ => 0 := rfl
    rw [e]
    exact ⟨integrable_const _, by simp [expected]⟩
  | succ n ih =>
    obtain ⟨hi,hk⟩ := ih (x + g.move (f 0)) (fun j => f j.succ)
    have h1 := EdenPlane.phase_int (g.valid (f 0)).2 (g.frame x (f 0))
    refine ⟨h1.add hi,?_⟩
    simp only [score,expected]
    rw [integral_add h1 hi,EdenPlane.phase_mean,hk]
    rfl

theorem stop (g : Grid) (m : ℕ) (x p : Vertex) (ds : List Step)
    (hp : g.In x p) :
    ∃ n ≤ m, ∃ f : Plan n,
      (n = m ∨ (p+displacement ds).1 ≤ x.1 + progress g n f + g.T) ∧
      ∀ w, score g x n f w ≤ pathCost (weights w) p ds := by
  induction m generalizing x p ds with
  | zero =>
    exact ⟨0,le_rfl,Fin.elim0,.inl rfl,fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩
  | succ m ih =>
    by_cases close : (p+displacement ds).1 ≤ x.1 + g.T
    · exact ⟨0,by omega,Fin.elim0,.inr (by simpa only [progress,add_zero] using close),
        fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩
    have more : Away g.T x (p+displacement ds) := Or.inr (Or.inl (le_of_not_ge close))
    have pos : 0 < g.T := g.split.symm ▸ Nat.add_pos_left g.positive _
    obtain ⟨v,a,b,rfl,hv⟩ := cut pos x p ds (g.interior hp) more
    obtain ⟨mark,hm,goal⟩ := g.next x v
    obtain ⟨n,hn,f,found,low⟩ := ih _ _ b hm
    refine ⟨n+1,by omega,Fin.cons mark f,?_,fun w => ?_⟩
    · rcases found with e|h
      · exact .inl (congrArg Nat.succ e)
      right
      rw [displacement_append,← add_assoc,hv.1]
      simp only [progress, Fin.cons_zero, Fin.cons_succ]
      rw [Prod.fst_add x (g.move mark)] at h
      rw [← add_assoc x.1]
      exact h
    · simp only [score, Fin.cons_zero, Fin.cons_succ,pathCost_append,hv.1]
      have center : (g.frame x mark).base.1 ≤ 0 ∧ (g.frame x mark).base.2 = 0 := by
        cases he : mark.1 <;> simp [Grid.frame,he]
      exact add_le_add (EdenPlane.phase_le (r := g.frame x mark) (g.valid mark).1
        center (g.first mark x p hp) goal hv w) (low w)

end EdenSkew
#check EdenSkew.stop
#print axioms EdenSkew.Grid.next
#print axioms EdenSkew.score_mean
#print axioms EdenSkew.stop
