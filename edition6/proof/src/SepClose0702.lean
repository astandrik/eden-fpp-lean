import SepFinish
import TriRawFit0702
import S6Stampk07020
import SepOrk07020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07020 : ∃ rs, Rectangle 7 0 2 false rs :=
  instance_done (d:=7) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk07020.forest)
    (l:=EdenSix.Rk07020.inkL) (r:=EdenSix.Rk07020.inkR)
    (by decide +kernel) Raw.fitted0702 ik07020L ik07020R EdenSix.Rk07020.complete

theorem done0702 : Account 7 0 2 :=
  separate Raw.fitted0702 (by unfold shared; omega) rectk07020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0702
