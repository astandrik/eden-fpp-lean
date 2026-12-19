import SepFinish
import TriRawFit1502
import S6Stampk15020
import SepOrk15020

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk15020 : ∃ rs, Rectangle 15 0 2 false rs :=
  instance_done (d:=15) (m:=0) (n:=2) (g:=false) (u:=EdenSix.Rk15020.forest)
    (l:=EdenSix.Rk15020.inkL) (r:=EdenSix.Rk15020.inkR)
    (by decide +kernel) Raw.fitted1502 ik15020L ik15020R EdenSix.Rk15020.complete

theorem done1502 : Account 15 0 2 :=
  separate Raw.fitted1502 (by unfold shared; omega) rectk15020

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done1502
