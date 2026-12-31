import Q7TInteger
import Q7ClipBend

/-! The gap reduction is one-sided, even with full rows on both sides. -/
namespace V7Gap
open EdenQuad EdenQuad.Paid
set_option autoImplicit false
set_option maxHeartbeats 14000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 20000000

def diff : ℤ :=
  12012105120987068569063276346922893892670889571400287126904897536000000000000000000000000000000000000000000000000000000000000000000000000000000

theorem integer_control :
    contactInt01 ⟨-16,0⟩ ⟨0,0⟩ none none -
    contactInt01 ⟨-17,0⟩ ⟨0,0⟩ none none = diff := by
  decide +kernel

theorem not_equal :
    contact G join01 edge01 ⟨-17,0⟩ ⟨0,0⟩ none none <
    contact G join01 edge01 ⟨-16,0⟩ ⟨0,0⟩ none none := by
  rw [contact01_eq,contact01_eq]
  apply div_lt_div_of_pos_right _ cd01_pos
  exact_mod_cast sub_pos.mp (integer_control.symm ▸ (show 0 < diff by decide +kernel) :
    0 < contactInt01 ⟨-16,0⟩ ⟨0,0⟩ none none - contactInt01 ⟨-17,0⟩ ⟨0,0⟩ none none)

end V7Gap
#print axioms V7Gap.integer_control
#print axioms V7Gap.not_equal
