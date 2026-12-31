import Q7SepFinish
import Q7RawFit1433
import Q7SStampA14330
import Q7SepOr14330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect14330 : ∃ rs, Rectangle 14 3 3 false rs :=
  instance_done (d:=14) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R14330.forest)
    (l:=EdenSeven.R14330.inkL) (r:=EdenSeven.R14330.inkR)
    (by decide +kernel) Raw.fitted1433 i14330L i14330R EdenSeven.R14330.complete
theorem done1433 : Account 14 3 3 :=
  separate Raw.fitted1433 (by unfold shared; omega) rect14330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1433
