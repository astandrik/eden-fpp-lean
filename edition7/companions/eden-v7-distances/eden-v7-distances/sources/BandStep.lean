import BandRope

/-! The envelope for one vertical increment depends only on the two prescribed displacements. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def move (L g : ℕ) (p : Vertex) (j : ℤ) : Vertex :=
  (p.1+L,p.2+(g:ℤ)*j)
def extra (J : ℕ) (j : ℤ) := j.natAbs-J
def amount (g J : ℕ) (B m : ℝ) (j : ℤ) :=
  B - priceRope (g-1) + m*g*extra J j

variable {L g J : ℕ} {B m : ℝ}

theorem sent (p : Vertex) {q : Vertex} (gpos : 0<g) (h : q.1=p.1+L) :
    ∃ j, spans (g-1) (move L g p j) q := by
  refine ⟨(q.2-p.2)/(g:ℤ),h,?_⟩
  have a := Int.emod_add_mul_ediv (q.2-p.2) (g:ℤ)
  have b := Int.emod_nonneg (q.2-p.2) (by omega : (g:ℤ)≠0)
  have c := Int.emod_lt_of_pos (q.2-p.2) (by omega : (0:ℤ)<g)
  dsimp only [move]
  omega

theorem charge_pair {p q : Vertex} (j : ℤ) (dx : q.1-p.1=(L:ℤ))
    (dy : q.2-p.2=(g:ℤ)*j) (hb : B ≤ avg (2*L)/2)
    (hm : m ≤ mu) (hj : B ≤ m*g*J) :
    B + m*g*extra J j ≤ ∫ w, fare p q w ∂law := by
  by_cases le : j.natAbs ≤ J
  · rw [extra,Nat.sub_eq_zero_of_le le,Nat.cast_zero,mul_zero,add_zero]
    exact hb.trans (horizontal dx)
  have h : q.2-p.2 = ((g*j.natAbs:ℕ):ℤ) ∨ q.2-p.2 = -((g*j.natAbs:ℕ):ℤ) := by
    rw [dy,Int.natCast_mul,Int.natCast_natAbs]
    rcases le_total 0 j with h|h
    · left;rw [abs_of_nonneg h]
    right; rw [abs_of_nonpos h,mul_neg,neg_neg]
  apply le_trans _ ((EdenBands.floor _ hm).trans (vertical h))
  rw [extra,Nat.cast_sub (by omega),Nat.cast_mul]
  linarith only [hj]

theorem toll_low (p : Vertex) (j : ℤ) (hb : B ≤ avg (2*L)/2)
    (hm : m ≤ mu) (hj : B ≤ m*g*J) :
    Integrable (toll (g-1) p (move L g p j)) law ∧
    amount g J B m j ≤ ∫ w, toll (g-1) p (move L g p j) w ∂law := by
  rw [amount,show B-priceRope (g-1)+m*g*extra J j = B+m*g*extra J j-priceRope (g-1) by ring]
  apply toll_mean
  · exact charge_pair j (by simp [move]) (by simp [move]) hb hm hj
  exact charge_pair j (by simp [top,move]) (by simp [top,move]) hb hm hj

theorem cut_x (x : Vertex) (ds : List Step) (c : ℤ) (h : x.1≤c)
    (last : c≤(x+displacement ds).1) :
    ∃ a b, ds=a++b ∧ (x+displacement a).1=c := by
  induction ds generalizing x with
  | nil =>
    refine ⟨[],[],rfl,?_⟩
    simp at last ⊢
    omega
  | cons d ds ih =>
    by_cases eq : x.1=c
    · exact ⟨[],d::ds,rfl,by simpa using eq⟩
    rw [displacement_cons,← add_assoc] at last
    have hx : (x+d.delta).1 ≤ c := by cases d <;> simp [Step.delta] <;> omega
    obtain ⟨a,b,rfl,e⟩ := ih _ hx last
    exact ⟨d::a,b,rfl,by rw [displacement_cons,← add_assoc,e]⟩

end EdenBands
#print axioms EdenBands.sent
#print axioms EdenBands.charge_pair
#print axioms EdenBands.toll_low
#print axioms EdenBands.cut_x
