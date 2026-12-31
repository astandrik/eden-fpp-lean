import Q7SepFinish
import Q7RawFit0801
import Q7SStampA08010
import Q7SepOr08010

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect08010 : ∃ rs, Rectangle 8 0 1 false rs :=
  instance_done (d:=8) (m:=0) (n:=1) (g:=false) (u:=EdenSeven.R08010.forest)
    (l:=EdenSeven.R08010.inkL) (r:=EdenSeven.R08010.inkR)
    (by decide +kernel) Raw.fitted0801 i08010L i08010R EdenSeven.R08010.complete
theorem done0801 : Account 8 0 1 :=
  separate Raw.fitted0801 (by unfold shared; omega) rect08010

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0801
