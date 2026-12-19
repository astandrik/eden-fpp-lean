import TriTelescope
import TriMoment

/-! Complete physical reduction. It requires only the same local hypotheses
and a scalar budget for either target length. -/
noncomputable section
namespace EdenTri
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 18000

variable {T L : ℕ} {G : Rule} {I J W : Two} {E : Row → Two}
  {v η ε lam r B : ℝ} {p : ℤ → ℝ}

theorem cross_of_initial
    (growth : Growth G) (sf : SupportFloor G) (glue : Glue G I)
    (ac : Accounting G I J E v) (ends : EndTests G E η)
    (win : Profit W) (tests : PairTests G I W E ε lam)
    (hl : 0 ≤ lam) (len : L ≤ 2*T) (hr : 0 < r)
    (bound : 4*v + 2*η + ((2*T:ℕ):ℝ)*ε + 3*lam ≤ 4*r)
    (init : price G (List.replicate (2*T+1) ground) ≤ B) :
    ((L:ℝ)-B)/r ≤ EdenPlane.crossing T L := by
  refine (faster len).flat_bound len hr (F := fun s ↦ potential G T s.val)
    (finish_est growth) ?_ (start T L) (start_sites T L) ((start_est G T L).trans_le init)
  intro s miss
  have pen := below_of_miss len s.property miss
  rw [rate_identity _ s pen]
  have rate := identity growth glue ac T s.val
  have a := bound_west growth sf ends s.property
  have b := bound_east growth sf ends s.property
  have m := total_bound growth sf s.property win tests hl
  linarith only [rate,bound,a,b,m]

theorem cross
    (growth : Growth G) (sf : SupportFloor G) (glue : Glue G I)
    (ac : Accounting G I J E v) (ends : EndTests G E η)
    (win : Profit W) (tests : PairTests G I W E ε lam)
    (pLaw : StencilLaw p) (flat : Flat G p)
    (hl : 0 ≤ lam) (len : L ≤ 2*T) (hr : 0 < r)
    (bound : 4*v + 2*η + ((2*T:ℕ):ℝ)*ε + 3*lam ≤ 4*r)
    (hb : 11 ≤ B) (startCap : ((2*T:ℕ):ℝ)*variance p ≤ (B-11)^2) :
    ((L:ℝ)-B)/r ≤ EdenPlane.crossing T L :=
  cross_of_initial growth sf glue ac ends win tests hl len hr bound
    (simple_start growth pLaw flat (2*T) hb startCap)

end EdenTri
#check EdenTri.cross
#print axioms EdenTri.cross_of_initial
#print axioms EdenTri.cross
