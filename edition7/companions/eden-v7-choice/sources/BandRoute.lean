import BandStep

/-! Fixed itineraries on successive vertical lines. Each change in height is an arbitrary integer and the part after the last line is unrestricted. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

abbrev Moves (k : ℕ) := Fin k → ℤ

def track (L g : ℕ) (p x : Vertex) : (k : ℕ) → Moves k → List Step → Prop
  | 0, _, _ => True
  | k+1, f, ds => ∃ (a b : List Step) (q : Vertex), ds=a++b ∧
      x+displacement a=q ∧ spans (g-1) p x ∧ spans (g-1) (move L g p (f 0)) q ∧
      track L g (move L g p (f 0)) q k (fun i ↦ f i.succ) b

def invoice (L g : ℕ) (p : Vertex) : (k : ℕ) → Moves k → Sample → ℝ
  | 0, _, _ => 0
  | k+1, f, w => toll (g-1) p (move L g p (f 0)) w +
      invoice L g (move L g p (f 0)) k (fun i ↦ f i.succ) w

variable {L g k J : ℕ} {B m : ℝ}

theorem existence (hg : 0<g) (p x : Vertex) (ds : List Step) (hx : spans (g-1) p x)
    (he : x.1+k*L ≤ (x+displacement ds).1) : ∃ f, track L g p x k f ds := by
  induction k generalizing p x ds with
  | zero => exact ⟨Fin.elim0,trivial⟩
  | succ k ih =>
    rw [Nat.cast_succ,add_mul,one_mul] at he
    have h0 : 0 ≤ (k:ℤ)*L := by positivity
    have hx0 := hx.1
    obtain ⟨a,b,rfl,e⟩ := cut_x x ds (p.1+L) (by omega) (by omega)
    obtain ⟨j,hj⟩ := sent p hg e
    rw [displacement_append,← add_assoc x] at he
    obtain ⟨f,h⟩ := ih _ _ b hj (by omega)
    exact ⟨Fin.cons j f,by
      simp only [track,Fin.cons_zero,Fin.cons_succ]
      exact ⟨a,b,_,rfl,rfl,hx,hj,h⟩⟩

theorem invoice_le {p x : Vertex} {ds : List Step} {f : Moves k}
    (r : track L g p x k f ds) (w : Sample) :
    invoice L g p k f w ≤ pathCost (weights w) x ds := by
  induction k generalizing p x ds with
  | zero => exact pathCost_nonneg (fun _ ↦ le_max_left _ _) _ _
  | succ k ih =>
    obtain ⟨a,b,q,rfl,he,hx,hq,t⟩ := r
    rw [pathCost_append,he,invoice]
    exact add_le_add (toll_le hx hq he w) (ih t)

theorem invoice_lower (p : Vertex) (f : Moves k) (hb : B ≤ avg (2*L)/2)
    (hm : m ≤ mu) (hj : B ≤ m*g*J) :
    Integrable (invoice L g p k f) law ∧
      (∑ i, amount g J B m (f i)) ≤ ∫ w, invoice L g p k f w ∂law := by
  induction k generalizing p with
  | zero =>
    change Integrable (fun _ ↦ (0:ℝ)) law ∧ _ ≤ ∫ _ : Sample, (0:ℝ) ∂law
    exact ⟨integrable_const _,by simp⟩
  | succ k ih =>
    obtain ⟨a,q⟩ := toll_low p (f 0) hb hm hj
    obtain ⟨b,r⟩ := ih (move L g p (f 0)) (fun i ↦ f i.succ)
    refine ⟨a.add b,?_⟩
    simp only [invoice]
    rw [integral_add a b,Fin.sum_univ_succ]
    exact add_le_add q r

abbrev Attempt (L g : ℕ) {k : ℕ} (f : Moves k) :=
  {ds // track L g 0 0 k f ds ∧ (bonds 0 ds).Nodup}
def support (L g : ℕ) {k : ℕ} (f : Moves k) (a : Attempt L g f) :=
  (bonds 0 a.val).toFinset
def value (L g : ℕ) {k : ℕ} (f : Moves k) := F (support L g f) (fun _ ↦ 0)
theorem cost {f : Moves k} (a : Attempt L g f) (w : Sample) :
    (∑ e ∈ support L g f a, max 0 (w e)) + (0:ℝ) = pathCost (weights w) 0 a.val := by
  rw [pathCost_finset a.property.2,add_zero]
  rfl

theorem within {f : Moves k} (a : Attempt L g f) (w : Sample) :
    value L g f w ≤ pathCost (weights w) 0 a.val := by
  rw [← cost a]
  apply ciInf_le
  refine ⟨0,?_⟩
  rintro _ ⟨b,rfl⟩
  exact (pathCost_nonneg (fun _ ↦ le_max_left _ _) 0 b.val).trans_eq (cost b w).symm

theorem mgf (f : Moves k) [Nonempty (Attempt L g f)] :
    Moments (value L g f) := F_moments _ _ fun _ ↦ le_rfl

theorem estimated (f : Moves k) [Nonempty (Attempt L g f)]
    (hb : B ≤ avg (2*L)/2) (hm : m ≤ mu) (hj : B ≤ m*g*J) :
    (∑ i, amount g J B m (f i)) ≤ ∫ w, value L g f w ∂law := by
  obtain ⟨it,lo⟩ := invoice_lower 0 f hb hm hj
  refine lo.trans (integral_mono it (mgf f).integrable ?_)
  intro w
  change invoice L g 0 k f w ≤ value L g f w
  unfold value F
  apply le_ciInf
  intro a
  exact (invoice_le a.property.1 w).trans_eq (cost a w).symm

end EdenBands
#print axioms EdenBands.existence
#print axioms EdenBands.invoice_lower
#print axioms EdenBands.mgf
#print axioms EdenBands.estimated
