import SepFinish
import TriRawFit0012
import S6Stampk00120
import SepOrk00120
import S6Stampk00121
import SepOrk00121

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk00120 : ∃ rs, Rectangle 0 1 2 false rs :=
  instance_done (d:=0) (m:=1) (n:=2) (g:=false) (u:=EdenSix.Rk00120.forest)
    (l:=EdenSix.Rk00120.inkL) (r:=EdenSix.Rk00120.inkR)
    (by decide +kernel) Raw.fitted0012 ik00120L ik00120R EdenSix.Rk00120.complete

theorem rectk00121 : ∃ rs, Rectangle 0 1 2 true rs :=
  instance_done (d:=0) (m:=1) (n:=2) (g:=true) (u:=EdenSix.Rk00121.forest)
    (l:=EdenSix.Rk00121.inkL) (r:=EdenSix.Rk00121.inkR)
    (by decide +kernel) Raw.fitted0012 ik00121L ik00121R EdenSix.Rk00121.complete

theorem done0012 : Account 0 1 2 :=
  common Raw.fitted0012 rectk00120 rectk00121

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0012
