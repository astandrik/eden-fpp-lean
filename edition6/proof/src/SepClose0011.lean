import SepFinish
import TriRawFit0011
import S6Stampk00110
import SepOrk00110
import S6Stampk00111
import SepOrk00111

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00110 : ∃ rs, Rectangle 0 1 1 false rs :=
  instance_done (d:=0) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk00110.forest)
    (l:=EdenSix.Rk00110.inkL) (r:=EdenSix.Rk00110.inkR)
    (by decide +kernel) Raw.fitted0011 ik00110L ik00110R EdenSix.Rk00110.complete

theorem rectk00111 : ∃ rs, Rectangle 0 1 1 true rs :=
  instance_done (d:=0) (m:=1) (n:=1) (g:=true) (u:=EdenSix.Rk00111.forest)
    (l:=EdenSix.Rk00111.inkL) (r:=EdenSix.Rk00111.inkR)
    (by decide +kernel) Raw.fitted0011 ik00111L ik00111R EdenSix.Rk00111.complete

theorem done0011 : Account 0 1 1 :=
  common Raw.fitted0011 rectk00110 rectk00111

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0011
