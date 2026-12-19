import BandUnit

/-! A path between two arbitrary points in vertical intervals pays for two prescribed displacements after adding the two vertical strings. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def top (p : Vertex) (g : ℕ) : Vertex := p + ((0:ℤ),(g:ℤ))
def spans (g : ℕ) (p x : Vertex) := x.1=p.1 ∧ p.2≤x.2 ∧ x.2 ≤ p.2+g
def rope (g : ℕ) (p : Vertex) (w : Sample) :=
  ∑ i ∈ range g, fare (top p i) (top p (i+1)) w

def priceRope (g : ℕ) : ℝ := 65/81*g

def toll (g : ℕ) (p q : Vertex) (w : Sample) :=
  (fare p q w + fare (top p g) (top q g) w - (rope g p w + rope g q w)) / 2

theorem adjacent (p : Vertex) (i : ℕ) :
    (∫ w, fare (top p i) (top p (i+1)) w ∂law) ≤ 65/81 := by
  let r : Frame := ⟨(0,0),top p i,true,false⟩
  have e : r.loc (1,0) = top p (i+1) := by simp [r,Frame.loc,Frame.sign,top,Prod.ext_iff,add_assoc]
  have a := integ (0,0) (1,0)
  have b : Integrable (fun w ↦ fare (0,0) (1,0) (r.pull w)) law :=
    (r.preserves.integrable_comp a.aestronglyMeasurable).mpr a
  have h (w : Sample) : fare (top p i) (top p (i+1)) w ≤ fare (0,0) (1,0) (r.pull w) := by
    rw [← e]
    exact rotated r _ _
  have v := integral_mono (integ _ _) b h
  rw [same_mean r a] at v
  exact v.trans Local.unit_price

theorem rope_cost (g : ℕ) (p : Vertex) :
    Integrable (rope g p) law ∧ (∫ w, rope g p w ∂law) ≤ priceRope g := by
  let c := fun i ↦ fare (top p i) (top p (i+1))
  have h (i : ℕ) (_ : i ∈ range g) : Integrable (c i) law := integ _ _
  refine ⟨integrable_finsetSum (range g) h,?_⟩
  change (∫ w, ∑ i ∈ range g, c i w ∂law) ≤ _
  rw [integral_finsetSum _ h]
  exact (sum_le_card_nsmul (range g) _ (65/81:ℝ) (fun i _ ↦ adjacent p i)).trans_eq
    (by rw [card_range,nsmul_eq_mul,mul_comm,priceRope])

theorem same (p : Vertex) (w : Sample) : fare p p w = 0 := by
  exact le_antisymm (pay (ds:=[]) (by simp) w) (restricted_nonneg (allowed_univ p p) w)

theorem rope_pays {g : ℕ} {p x : Vertex} (h : spans g p x) (w : Sample) :
    fare p x w + fare x (top p g) w ≤ rope g p w := by
  unfold spans at h
  induction g generalizing x with
  | zero =>
    have he : x=p := Prod.ext h.1 (by omega)
    subst x
    have eq : top p 0 = p := by ext <;> simp [top]
    simp [rope,eq,same]
  | succ g ih =>
    rw [rope,sum_range_succ]
    by_cases hy : x.2 ≤ p.2+g
    · have v := ih (x:=x) ⟨h.1,h.2.1,hy⟩
      have j := via x (top p g) (top p (g+1)) w
      unfold rope at v
      linarith only [v,j]
    have eq : x=top p (g+1) := by
      ext <;> dsimp [top] <;> omega
    subst x
    have v := ih (x:=top p g) (by simp [top])
    rw [same,add_zero] at v ⊢
    exact (via p (top p g) (top p (g+1)) w).trans (add_le_add_left v _)

theorem toll_le {g : ℕ} {p q x y : Vertex} {ds : List Step}
    (a : spans g p x) (b : spans g q y) (h : x+displacement ds=y) (w : Sample) :
    toll g p q w ≤ pathCost (weights w) x ds := by
  have ab (r s : Vertex) : fare r s w ≤ fare r x w + fare x y w + fare y s w :=
    (via r y s w).trans (add_le_add_left (via r x y w) _)
  have first := ab p q
  have last := ab (top p g) (top q g)
  rw [commute y q] at first
  rw [commute (top p g) x] at last
  unfold toll
  linarith only [first,last,rope_pays a w,rope_pays b w,pay h w]

theorem toll_mean (g : ℕ) (p q : Vertex) {c : ℝ}
    (first : c ≤ ∫ w, fare p q w ∂law)
    (endpts : c ≤ ∫ w, fare (top p g) (top q g) w ∂law) :
    Integrable (toll g p q) law ∧ c-priceRope g ≤ ∫ w, toll g p q w ∂law := by
  obtain ⟨ip,xp⟩ := rope_cost g p
  obtain ⟨iq,xq⟩ := rope_cost g q
  have a := integ p q
  have b := integ (top p g) (top q g)
  refine ⟨((a.add b).sub (ip.add iq)).div_const _,?_⟩
  unfold toll
  have ia : Integrable (fun w ↦ fare p q w + fare (top p g) (top q g) w) law := a.add b
  have ib : Integrable (fun w ↦ rope g p w + rope g q w) law := ip.add iq
  rw [integral_div,integral_sub ia ib,integral_add a b,
    integral_add ip iq]
  linarith only [first,endpts,xp,xq]

end EdenBands
#print axioms EdenBands.toll_le
#print axioms EdenBands.toll_mean
