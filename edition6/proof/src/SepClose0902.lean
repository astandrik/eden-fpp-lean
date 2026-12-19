import SepFinish
import TriRawFit0902
import S6Stampk09020
import SepOrk09020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09020 : ∃ rs, Rectangle 9 0 2 false rs :=
  instance_done (d:=9) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk09020.forest)
    (l:=EdenSix.Rk09020.inkL) (r:=EdenSix.Rk09020.inkR)
    (by decide +kernel) Raw.fitted0902 ik09020L ik09020R EdenSix.Rk09020.complete

theorem done0902 : Account 9 0 2 :=
  separate Raw.fitted0902 (by unfold shared; omega) rectk09020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0902
