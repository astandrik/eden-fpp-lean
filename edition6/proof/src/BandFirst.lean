import BandRoute

/-! At the first line the source is fixed. Only the arrival segment is charged. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

variable {L g J : ℕ} {m : ℝ}

def half (g : ℕ) (p : Vertex) (w : Sample) :=
  (fare 0 p w + fare 0 (top p (g-1)) w - rope (g-1) p w) / 2

theorem one_side {p x : Vertex} {ds : List Step} (h : spans (g-1) p x)
    (dx : 0+displacement ds = x) (w : Sample) :
    half g p w ≤ pathCost (weights w) 0 ds := by
  have a := via 0 x p w
  rw [commute x p] at a
  have b := via 0 x (top p (g-1)) w
  unfold half
  linarith only [a,b,rope_pays h w,pay dx w]

theorem extent {j : ℤ} {v : ℕ} (hv : v ≤ g) (hj : L+g ≤ g*J)
    (big : J < j.natAbs) :
    L+g*extra J j ≤ ((g:ℤ)*j+v).natAbs := by
  have e : g*j.natAbs ≤ ((g:ℤ)*j+v).natAbs + v := by
    have h := Int.natAbs_add_le ((g:ℤ)*j+v) (-(v:ℤ))
    simpa only [add_neg_cancel_right,Int.natAbs_mul,Int.natAbs_neg,Int.natAbs_natCast] using h
  have h : g*J ≤ g*j.natAbs := Nat.mul_le_mul_left _ big.le
  rw [extra,Nat.mul_sub]
  omega

theorem one_endpoint (hm : m ≤ mu) (pos : 0≤m) (hj : L+g ≤ g*J) (j : ℤ)
    {p : Vertex} (h1 : p.1=L) (v : ℕ) (hv : v≤g) (h2 : p.2=g*j+v) :
    m*L+m*g*extra J j ≤ ∫ w, fare 0 p w ∂law := by
  by_cases t : j.natAbs ≤ J
  · rw [extra,Nat.sub_eq_zero_of_le t,Nat.cast_zero,mul_zero,add_zero]
    exact (EdenBands.floor L hm).trans (horizontal (by simpa using h1))
  have D : (p.2 - (0:Vertex).2 = (p.2.natAbs:ℤ) ∨ p.2 - (0:Vertex).2 = -(p.2.natAbs:ℤ)) :=
    by simp only [Prod.snd_zero];omega
  refine le_trans ?_ ((EdenBands.floor _ hm).trans (vertical D))
  have b : L+g*extra J j ≤ p.2.natAbs := by rw [h2];exact extent hv hj (by omega)
  have q := mul_le_mul_of_nonneg_left (Nat.cast_le (α:=ℝ) |>.mpr b) pos
  push_cast at q
  linarith only [q]

theorem half_mean (hm : m ≤ mu) (pos : 0≤m) (hj : L+g ≤ g*J) (j : ℤ) :
    Integrable (half g (move L g 0 j)) law ∧
    amount g J (m*L+priceRope (g-1)/2) m j ≤ ∫ w, half g (move L g 0 j) w ∂law := by
  let p := move L g 0 j
  have left : m*L+m*g*extra J j ≤ ∫ w, fare 0 p w ∂law :=
    one_endpoint hm pos hj j (by simp [p,move]) 0 (by omega) (by simp [p,move])
  have right : m*L+m*g*extra J j ≤ ∫ w, fare 0 (top p (g-1)) w ∂law :=
    one_endpoint hm pos hj j (by simp [top,p,move]) (g-1) (by omega) (by simp [top,p,move])
  have a := integ 0 p
  have b := integ 0 (top p (g-1))
  have c : Integrable (fun w ↦ fare 0 p w + fare 0 (top p (g-1)) w) law := a.add b
  obtain ⟨d,e⟩ := rope_cost (g-1) p
  refine ⟨(c.sub d).div_const _,?_⟩
  change _ ≤ ∫ w, half g p w ∂law
  rw [amount]
  unfold half
  rw [integral_div,integral_sub c d,integral_add a b]
  linarith only [left,right,e]

theorem first_invoice (f : Moves 1) [Nonempty (Attempt L g f)]
    (hm : m ≤ mu) (pos : 0 ≤ m) (hj : L+g ≤ g*J) :
    (∑ i, amount g J (m*L+priceRope (g-1)/2) m (f i)) ≤ ∫ w, value L g f w ∂law := by
  obtain ⟨a,h⟩ := half_mean hm pos hj (f 0)
  rw [Fin.sum_univ_one]
  refine h.trans (integral_mono a (mgf f).integrable ?_)
  intro w
  change _ ≤ value L g f w
  unfold value F
  apply le_ciInf
  rintro ⟨ds,hd,hn⟩
  rw [cost (L:=L) (g:=g) (f:=f) ⟨ds,hd,hn⟩]
  obtain ⟨p,q,x,rfl,dx,_,hx,_⟩ := hd
  dsimp only
  rw [pathCost_append]
  exact (one_side hx dx w).trans (le_add_of_nonneg_right
    (pathCost_nonneg (fun _ ↦ le_max_left _ _) _ _))

end EdenBands
#print axioms EdenBands.extent
#print axioms EdenBands.one_endpoint
#print axioms EdenBands.first_invoice
