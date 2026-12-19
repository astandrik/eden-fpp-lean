import SepFinish
import TriRawFit0920
import S6Stampk09200
import SepOrk09200

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk09200 : ∃ rs, Rectangle 9 2 0 false rs :=
  instance_done (d:=9) (m:=2) (n:=0) (g:=false) (u:=EdenSix.Rk09200.forest)
    (l:=EdenSix.Rk09200.inkL) (r:=EdenSix.Rk09200.inkR)
    (by decide +kernel) Raw.fitted0920 ik09200L ik09200R EdenSix.Rk09200.complete

theorem done0920 : Account 9 2 0 :=
  separate Raw.fitted0920 (by unfold shared; omega) rectk09200

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0920
