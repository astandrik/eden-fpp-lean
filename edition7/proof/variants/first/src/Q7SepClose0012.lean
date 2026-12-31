import Q7SepFinish
import Q7RawFit0012
import Q7SStampA00120
import Q7SepOr00120
import Q7SStampA00121
import Q7SepOr00121

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00120 : ∃ rs, Rectangle 0 1 2 false rs :=
  instance_done (d:=0) (m:=1) (n:=2) (g:=false) (u:=EdenSeven.R00120.forest)
    (l:=EdenSeven.R00120.inkL) (r:=EdenSeven.R00120.inkR)
    (by decide +kernel) Raw.fitted0012 i00120L i00120R EdenSeven.R00120.complete

theorem rect00121 : ∃ rs, Rectangle 0 1 2 true rs :=
  instance_done (d:=0) (m:=1) (n:=2) (g:=true) (u:=EdenSeven.R00121.forest)
    (l:=EdenSeven.R00121.inkL) (r:=EdenSeven.R00121.inkR)
    (by decide +kernel) Raw.fitted0012 i00121L i00121R EdenSeven.R00121.complete
theorem done0012 : Account 0 1 2 :=
  common Raw.fitted0012 rect00120 rect00121

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0012
