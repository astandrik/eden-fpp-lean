import TriGeometry
import TriTelescope
import TrGrowth
import TrCashLaw

/-! Two controls for the exact row convention. The skipped-row comparison
differs strictly from an ordinary cut on any three identical rows. -/
noncomputable section
namespace V6CutAudit
open EdenTri EdenTri.Paid
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 24000
set_option exponentiation.threshold 800000

def valley : EdenTri.Field := fun z ↦ if z = 0 then ⟨0,0⟩ else ⟨1,0⟩

theorem centre :
    (∀ z, neighbour 1 0 z → 1 ≤ (valley z).h) ∧ ¬occupied 1 valley 0 1 := by
  constructor
  · intro z hz
    obtain ⟨_,h⟩ := hz
    have h0 : z ≠ 0 := by omega
    simp [valley,h0]
  · intro h
    have := h.1
    simp [valley] at this

theorem strict_cash (s t : Fin 4) (x : ℤ) :
    0 < Cash.price false s t x := by
  have check : ∀ u v : Fin 4, 0 < Cash.code false u v (-72) := by decide +kernel
  have first : 0 < Cash.tab false s t (-72) :=
    div_pos (by exact_mod_cast check s t) Cash.dp
  by_cases h : x < -72
  · rw [Cash.price,if_pos h]
    exact mul_pos first (pow_pos Cash.small.1 _)
  have boundary : 0 < Cash.price false s t (-72) := by
    rw [Cash.inside _ _ _ _ (by norm_num) (by norm_num)]
    exact first
  exact lt_of_lt_of_le boundary (Cash.mono _ _ _ (le_of_not_gt h))

theorem below (a b : Pt) : Cash.lookup false (some a) (some b) < 1 := by
  have e := (Cash.profit false).symm (some a) (some b)
  have p : 0 < Cash.lookup false (some b) (some a) :=
    strict_cash b.2 a.2 (a.1-b.1)
  linarith only [e,p]

theorem weight_lt (w : Weights) (pos : ∀ t ∈ w, 0 ≤ t.1)
    (some_mass : 0 < act w (fun _ ↦ 1)) {f : Atm → ℝ}
    (h : ∀ x, f (some x) < 1) :
    act w f < act w (fun _ ↦ 1) := by
  induction w with
  | nil => simp [act] at some_mass
  | cons x w ih =>
    have hx := pos x (List.mem_cons_self ..)
    have hw : ∀ t ∈ w, 0 ≤ t.1 := fun t ht ↦ pos t (List.mem_cons_of_mem _ ht)
    change x.1 * f (some x.2) + act w f < x.1 * 1 + act w (fun _ ↦ 1)
    rcases hx.eq_or_lt with eq|gt
    · have left : 0 < act w (fun _ ↦ 1) := by
        change 0 < x.1*1 + act w (fun _ ↦ 1) at some_mass
        simpa only [← eq,zero_mul,zero_add] using some_mass
      rw [← eq,zero_mul,zero_mul,zero_add,zero_add]
      exact ih hw left
    · exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left (h x.2) gt)
        (act_mono w hw (fun t ↦ (h t).le))

theorem one (r : Row) (a : Atm) {f : Atm → ℝ} (h : ∀ x, f (some x) < 1) :
    act (G r a) f < 1 := by
  have mass := growth.unit r a
  exact (weight_lt _ (growth.positive r a) (by rw [mass]; norm_num) h).trans_eq mass

theorem omission (r : Row) :
    psi G (Cash.lookup false) 1 (fun _ ↦ r) 1 -
        psi G (Cash.lookup false) 1 (fun _ ↦ r) 4 = 1 ∧
    both G [r] [r,r] (Cash.lookup false) -
        psi G (Cash.lookup false) 1 (fun _ ↦ r) 4 < 1 := by
  have a : psi G (Cash.lookup false) 1 (fun _ ↦ r) 1 = 1 := by
    change ev G [r,r] (Cash.lookup false none) = 1
    exact ev_fixed growth r [r] _ 1 (fun _ ↦ rfl)
  have b : psi G (Cash.lookup false) 1 (fun _ ↦ r) 4 = 0 := by
    change ev G [r,r,r] (fun x ↦ Cash.lookup false x none) = 0
    exact ev_fixed growth r [r,r] _ 0 (fun _ ↦ rfl)
  rw [a,b,sub_zero,sub_zero]
  refine ⟨rfl,?_⟩
  simp only [both,ev]
  exact one r none fun x ↦ one r none fun y ↦ one r (some y) fun z ↦ below x z

end V6CutAudit
#check V6CutAudit.omission
#print axioms V6CutAudit.centre
#print axioms V6CutAudit.strict_cash
#print axioms V6CutAudit.below
#print axioms V6CutAudit.weight_lt
#print axioms V6CutAudit.one
#print axioms V6CutAudit.omission
