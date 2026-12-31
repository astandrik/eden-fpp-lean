import Q7TriLink
import Q7TriSheet1600
import Q7RawFit1600
import Q7SStampA16000
import Q7TriSeal16000
import Q7TriClose1601
import Q7TriSheet1602
import Q7RawFit1602
import Q7SStampA16020
import Q7TriSeal16020
import Q7TriSheet1603
import Q7RawFit1603
import Q7SStampA16030
import Q7TriSeal16030

namespace EdenSeven.R16000

theorem rightSeal : guard forest = true ∧ twin forest book 16 flagR 0 c1600 = true :=
  ⟨clean,region_full colsCount side0to340.valid⟩

end EdenSeven.R16000
#print axioms EdenSeven.R16000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16000 : Claim Tilt.profit Tilt.tilt 16 0 0 false :=
  pass (d:=16) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1600 Tilt.data_ok
    Face1600.readyL Face1600.readyR
    EdenSeven.R16000.rightSeal EdenSeven.Reprice.Bill16000.checked

theorem done1600 : Size 16 0 0 ∧ Claims Tilt.profit Tilt.tilt 16 0 0 :=
  ⟨boxSize Raw.fitted1600, one_claim full16000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1600

namespace EdenSeven.R16020

theorem rightSeal : guard forest = true ∧ twin forest book 16 flagR 0 c1602 = true :=
  ⟨clean,region_full colsCount side0to340.valid⟩

end EdenSeven.R16020
#print axioms EdenSeven.R16020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16020 : Claim Tilt.profit Tilt.tilt 16 0 2 false :=
  pass (d:=16) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1602 Tilt.data_ok
    Face1602.readyL Face1602.readyR
    EdenSeven.R16020.rightSeal EdenSeven.Reprice.Bill16020.checked

theorem done1602 : Size 16 0 2 ∧ Claims Tilt.profit Tilt.tilt 16 0 2 :=
  ⟨boxSize Raw.fitted1602, one_claim full16020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1602

namespace EdenSeven.R16030

theorem rightSeal : guard forest = true ∧ twin forest book 16 flagR 0 c1603 = true :=
  ⟨clean,region_full colsCount side0to340.valid⟩

end EdenSeven.R16030
#print axioms EdenSeven.R16030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full16030 : Claim Tilt.profit Tilt.tilt 16 0 3 false :=
  pass (d:=16) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1603 Tilt.data_ok
    Face1603.readyL Face1603.readyR
    EdenSeven.R16030.rightSeal EdenSeven.Reprice.Bill16030.checked

theorem done1603 : Size 16 0 3 ∧ Claims Tilt.profit Tilt.tilt 16 0 3 :=
  ⟨boxSize Raw.fitted1603, one_claim full16030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1603

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector16 (m n : ℕ) (h : Raw.central 16 m n) :
    Size 16 m n ∧ Claims Tilt.profit Tilt.tilt 16 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1600
  · exact done1601
  · exact done1602
  · exact done1603
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector16
