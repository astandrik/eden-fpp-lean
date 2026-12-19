import SepFinish
import TriRawFit0720
import S6Stampk07200
import SepOrk07200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07200 : ∃ rs, Rectangle 7 2 0 false rs :=
  instance_done (d:=7) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk07200.forest)
    (l:=EdenSix.Rk07200.inkL) (r:=EdenSix.Rk07200.inkR)
    (by decide +kernel) Raw.fitted0720 ik07200L ik07200R EdenSix.Rk07200.complete

theorem done0720 : Account 7 2 0 :=
  separate Raw.fitted0720 (by unfold shared; omega) rectk07200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0720
