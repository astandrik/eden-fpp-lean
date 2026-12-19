import SepFinish
import TriRawFit0200
import S6Stampk02000
import SepOrk02000

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk02000 : ∃ rs, Rectangle 2 0 0 false rs :=
  instance_done (d:=2) (m:=0) (n:=0) (g:=false) (u:=EdenSix.Rk02000.forest)
    (l:=EdenSix.Rk02000.inkL) (r:=EdenSix.Rk02000.inkR)
    (by decide +kernel) Raw.fitted0200 ik02000L ik02000R EdenSix.Rk02000.complete

theorem done0200 : Account 2 0 0 :=
  separate Raw.fitted0200 (by unfold shared; omega) rectk02000

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0200
