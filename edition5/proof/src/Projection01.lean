import TemplateViews01
import TemplatePrice01

/-! The integer CDF projection of every exterior view fits the common price boxes. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def projection01 (q : View) (lo : ℤ) (i : ℕ) : ℤ :=
  profile01 q (lo + ((i/3 : ℕ) : ℤ)) (i%3)

theorem view01_projection (q : View) (lo : ℤ) (i : ℕ) :
    view g01 (fun a ↦ (pos01 a (lo + ((i/3 : ℕ) : ℤ)) (i%3) : ℝ)) q =
      (projection01 q lo i : ℝ) / 10^52 :=
  view01_profile q _ _ (by omega)

theorem projection01_fits (q : View) (lo : ℤ) (n : ℕ) :
    EdenPrice.Fits EdenPrice.g01 lo n (projection01 q lo) := by
  rcases profile01_template q with empty | ⟨h,k,e⟩
  · subst q
    apply template01_fits 0 (lo-9)
    intro i _
    have e : template01 0 (lo-9) (lo + ((i/3 : ℕ) : ℤ)) (i%3) =
        if i%3 = 0 then 10^52 else 0 := by
      rw [template01, if_neg (by omega), if_pos (by omega)]
    rw [projection01, profile01_none, e]
  · apply template01_fits k h
    intro i _
    exact e _ _ (by omega)

end EdenForty

#check EdenForty.view01_projection
#check EdenForty.projection01_fits
#print axioms EdenForty.view01_projection
#print axioms EdenForty.projection01_fits
