import SepFinish
import TriRawFit0102
import S6Stampk01020
import SepOrk01020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk01020 : ∃ rs, Rectangle 1 0 2 false rs :=
  instance_done (d:=1) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk01020.forest)
    (l:=EdenSix.Rk01020.inkL) (r:=EdenSix.Rk01020.inkR)
    (by decide +kernel) Raw.fitted0102 ik01020L ik01020R EdenSix.Rk01020.complete

theorem done0102 : Account 1 0 2 :=
  separate Raw.fitted0102 (by unfold shared; omega) rectk01020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0102
