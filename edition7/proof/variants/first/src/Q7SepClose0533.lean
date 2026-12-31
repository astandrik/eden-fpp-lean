import Q7SepFinish
import Q7RawFit0533
import Q7SStampA05330
import Q7SepOr05330

namespace EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000


theorem rect05330 : ∃ rs, Rectangle 5 3 3 false rs :=
  instance_done (d:=5) (m:=3) (n:=3) (g:=false) (u:=EdenSeven.R05330.forest)
    (l:=EdenSeven.R05330.inkL) (r:=EdenSeven.R05330.inkR)
    (by decide +kernel) Raw.fitted0533 i05330L i05330R EdenSeven.R05330.complete
theorem done0533 : Account 5 3 3 :=
  separate Raw.fitted0533 (by unfold shared; omega) rect05330

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.done0533
