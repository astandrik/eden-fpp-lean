import Q7SepFinish
import Q7RawFit0011
import Q7SStampA00110
import Q7SepOr00110
import Q7SStampA00111
import Q7SepOr00111

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect00110 : ∃ rs, Rectangle 0 1 1 false rs :=
  instance_done (d:=0) (m:=1) (n:=1) (g:=false) (u:=EdenSeven.R00110.forest)
    (l:=EdenSeven.R00110.inkL) (r:=EdenSeven.R00110.inkR)
    (by decide +kernel) Raw.fitted0011 i00110L i00110R EdenSeven.R00110.complete

theorem rect00111 : ∃ rs, Rectangle 0 1 1 true rs :=
  instance_done (d:=0) (m:=1) (n:=1) (g:=true) (u:=EdenSeven.R00111.forest)
    (l:=EdenSeven.R00111.inkL) (r:=EdenSeven.R00111.inkR)
    (by decide +kernel) Raw.fitted0011 i00111L i00111R EdenSeven.R00111.complete
theorem done0011 : Account 0 1 1 :=
  common Raw.fitted0011 rect00110 rect00111

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0011
