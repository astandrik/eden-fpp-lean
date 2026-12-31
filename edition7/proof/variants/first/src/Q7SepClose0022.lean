import Q7SepFinish
import Q7RawFit0022
import Q7SStampA00220
import Q7SepOr00220
import Q7SStampA00221
import Q7SepOr00221

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00220 : ∃ rs, Rectangle 0 2 2 false rs :=
  instance_done (d:=0) (m:=2) (n:=2) (g:=false) (u:=EdenSeven.R00220.forest)
    (l:=EdenSeven.R00220.inkL) (r:=EdenSeven.R00220.inkR)
    (by decide +kernel) Raw.fitted0022 i00220L i00220R EdenSeven.R00220.complete

theorem rect00221 : ∃ rs, Rectangle 0 2 2 true rs :=
  instance_done (d:=0) (m:=2) (n:=2) (g:=true) (u:=EdenSeven.R00221.forest)
    (l:=EdenSeven.R00221.inkL) (r:=EdenSeven.R00221.inkR)
    (by decide +kernel) Raw.fitted0022 i00221L i00221R EdenSeven.R00221.complete
theorem done0022 : Account 0 2 2 :=
  common Raw.fitted0022 rect00220 rect00221

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0022
