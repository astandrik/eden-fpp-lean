import SepFinish
import TriRawFit0711
import S6Stampk07110
import SepOrk07110

namespace EdenTri.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000


theorem rectk07110 : ∃ rs, Rectangle 7 1 1 false rs :=
  instance_done (d:=7) (m:=1) (n:=1) (g:=false) (u:=EdenSix.Rk07110.forest)
    (l:=EdenSix.Rk07110.inkL) (r:=EdenSix.Rk07110.inkR)
    (by decide +kernel) Raw.fitted0711 ik07110L ik07110R EdenSix.Rk07110.complete

theorem done0711 : Account 7 1 1 :=
  separate Raw.fitted0711 (by unfold shared; omega) rectk07110

end EdenTri.GridFee
#print axioms EdenTri.GridFee.done0711
