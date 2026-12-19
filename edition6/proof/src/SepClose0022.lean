import SepFinish
import TriRawFit0022
import S6Stampk00220
import SepOrk00220
import S6Stampk00221
import SepOrk00221

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00220 : ∃ rs, Rectangle 0 2 2 false rs :=
  instance_done (d:=0) (m:=2) (n:=2) (g:=false) (u:=EdenSix.Rk00220.forest)
    (l:=EdenSix.Rk00220.inkL) (r:=EdenSix.Rk00220.inkR)
    (by decide +kernel) Raw.fitted0022 ik00220L ik00220R EdenSix.Rk00220.complete

theorem rectk00221 : ∃ rs, Rectangle 0 2 2 true rs :=
  instance_done (d:=0) (m:=2) (n:=2) (g:=true) (u:=EdenSix.Rk00221.forest)
    (l:=EdenSix.Rk00221.inkL) (r:=EdenSix.Rk00221.inkR)
    (by decide +kernel) Raw.fitted0022 ik00221L ik00221R EdenSix.Rk00221.complete

theorem done0022 : Account 0 2 2 :=
  common Raw.fitted0022 rectk00220 rectk00221

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0022
