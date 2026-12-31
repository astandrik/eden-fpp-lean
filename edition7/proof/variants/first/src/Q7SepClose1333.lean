import Q7SepFinish
import Q7RawFit1333
import Q7SStampA13330
import Q7SepOr13330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect13330 : ∃ rs, Rectangle 13 3 3 false rs :=
  instance_done (d:=13) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R13330.forest)
    (l:=EdenSeven.R13330.inkL) (r:=EdenSeven.R13330.inkR)
    (by decide +kernel) Raw.fitted1333 i13330L i13330R EdenSeven.R13330.complete
theorem done1333 : Account 13 3 3 :=
  separate Raw.fitted1333 (by unfold shared; omega) rect13330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done1333
