import Q7RawFitBridge
import Q7LagPass01
import Q7LagPass55
import Q7SStamp16010
import Q7SepFinish

/-! Independent controls on real input data. In each pair the first assertion
is the original check. The second changes exactly one value or parameter. -/
namespace EdenQuad.Controls
open EdenSeven EdenSeven.R16010 Propagate Propagate.Cert
set_option autoImplicit false
set_option maxHeartbeats 26000000
set_option maxRecDepth 56000
set_option exponentiation.threshold 30000000

def sample : Atlas := c1601.getD 160 (fun _ ↦ 0)
def changed (i : Fin 4) := sample i + if i.val = 0 then 1 else 0

theorem raw_digit :
    Raw.fitLine 16 0 1 160 sample = true ∧
    Raw.fitLine 16 0 1 160 changed = false := by
  decide +kernel

theorem first_lag :
    Propagate.test 0 a00 m01 cost01 0 (-12,0) = true ∧
    Propagate.test 0 a00 m01 0 0 (-12,0) = false := by
  decide +kernel

theorem last_lag :
    Propagate.test 54 a54 m55 cost55 0 (-12,0) = true ∧
    Propagate.test 54 a54 m55 0 0 (-12,0) = false := by
  decide +kernel

theorem lag_rate : Bound cost55 54 ∧ ¬ Bound (cost55+1) 54 := by
  unfold Bound
  decide +kernel

theorem payments :
    under forest book paymentR flagR = true ∧
    under forest book 0 flagR = false := by
  exact ⟨funds,by decide +kernel⟩

theorem orientation :
    GridFee.chosen 0 1 2 true ∧ GridFee.chosen 0 1 2 false ∧ ¬ GridFee.chosen 0 1 3 true := by
  unfold GridFee.chosen GridFee.shared
  decide +kernel

theorem dense_only : Raw.central 16 0 1 ∧ ¬ Raw.central 16 1 1 := by
  unfold Raw.central
  omega

theorem wrong_size : ¬ Raw.Fitted 16 0 1 c1601.tail := by
  intro h
  have a := h.length
  rw [List.length_tail,colsCount] at a
  omega

end EdenQuad.Controls
#print axioms EdenQuad.Controls.raw_digit
#print axioms EdenQuad.Controls.first_lag
#print axioms EdenQuad.Controls.last_lag
#print axioms EdenQuad.Controls.lag_rate
#print axioms EdenQuad.Controls.payments
#print axioms EdenQuad.Controls.orientation
#print axioms EdenQuad.Controls.dense_only
#print axioms EdenQuad.Controls.wrong_size
