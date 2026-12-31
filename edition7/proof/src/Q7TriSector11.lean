import Q7TriLink
import Q7TriSheet1100
import Q7RawFit1100
import Q7SStampA11000
import Q7TriSeal11000
import Q7TriSheet1101
import Q7RawFit1101
import Q7SStampA11010
import Q7TriSeal11010
import Q7TriSheet1102
import Q7RawFit1102
import Q7SStampA11020
import Q7TriSeal11020
import Q7TriSheet1103
import Q7RawFit1103
import Q7SStampA11030
import Q7TriSeal11030
import Q7TriSheet1110
import Q7RawFit1110
import Q7SStampA11100
import Q7TriSeal11100
import Q7TriSheet1111
import Q7RawFit1111
import Q7SStampA11110
import Q7TriSeal11110
import Q7TriSheet1112
import Q7RawFit1112
import Q7SStampA11120
import Q7TriSeal11120
import Q7TriSheet1113
import Q7RawFit1113
import Q7SStampA11130
import Q7TriSeal11130
import Q7TriSheet1120
import Q7RawFit1120
import Q7SStampA11200
import Q7TriSeal11200
import Q7TriSheet1121
import Q7RawFit1121
import Q7SStampA11210
import Q7TriSeal11210
import Q7TriSheet1122
import Q7RawFit1122
import Q7SStampA11220
import Q7TriSeal11220
import Q7TriSheet1123
import Q7RawFit1123
import Q7SStampA11230
import Q7TriSeal11230
import Q7TriSheet1130
import Q7RawFit1130
import Q7SStampA11300
import Q7TriSeal11300
import Q7TriSheet1131
import Q7RawFit1131
import Q7SStampA11310
import Q7TriSeal11310
import Q7TriSheet1132
import Q7RawFit1132
import Q7SStampA11320
import Q7TriSeal11320
import Q7TriSheet1133
import Q7RawFit1133
import Q7SStampA11330
import Q7TriSeal11330

namespace EdenSeven.R11000

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1100 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11000
#print axioms EdenSeven.R11000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11000 : Claim Tilt.profit Tilt.tilt 11 0 0 false :=
  pass (d:=11) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1100 Tilt.data_ok
    Face1100.readyL Face1100.readyR
    EdenSeven.R11000.rightSeal EdenSeven.Reprice.Bill11000.checked

theorem done1100 : Size 11 0 0 ∧ Claims Tilt.profit Tilt.tilt 11 0 0 :=
  ⟨boxSize Raw.fitted1100, one_claim full11000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1100

namespace EdenSeven.R11010

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1101 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11010
#print axioms EdenSeven.R11010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11010 : Claim Tilt.profit Tilt.tilt 11 0 1 false :=
  pass (d:=11) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1101 Tilt.data_ok
    Face1101.readyL Face1101.readyR
    EdenSeven.R11010.rightSeal EdenSeven.Reprice.Bill11010.checked

theorem done1101 : Size 11 0 1 ∧ Claims Tilt.profit Tilt.tilt 11 0 1 :=
  ⟨boxSize Raw.fitted1101, one_claim full11010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1101

namespace EdenSeven.R11020

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1102 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11020
#print axioms EdenSeven.R11020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11020 : Claim Tilt.profit Tilt.tilt 11 0 2 false :=
  pass (d:=11) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1102 Tilt.data_ok
    Face1102.readyL Face1102.readyR
    EdenSeven.R11020.rightSeal EdenSeven.Reprice.Bill11020.checked

theorem done1102 : Size 11 0 2 ∧ Claims Tilt.profit Tilt.tilt 11 0 2 :=
  ⟨boxSize Raw.fitted1102, one_claim full11020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1102

namespace EdenSeven.R11030

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1103 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11030
#print axioms EdenSeven.R11030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11030 : Claim Tilt.profit Tilt.tilt 11 0 3 false :=
  pass (d:=11) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1103 Tilt.data_ok
    Face1103.readyL Face1103.readyR
    EdenSeven.R11030.rightSeal EdenSeven.Reprice.Bill11030.checked

theorem done1103 : Size 11 0 3 ∧ Claims Tilt.profit Tilt.tilt 11 0 3 :=
  ⟨boxSize Raw.fitted1103, one_claim full11030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1103

namespace EdenSeven.R11100

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1110 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11100
#print axioms EdenSeven.R11100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11100 : Claim Tilt.profit Tilt.tilt 11 1 0 false :=
  pass (d:=11) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1110 Tilt.data_ok
    Face1110.readyL Face1110.readyR
    EdenSeven.R11100.rightSeal EdenSeven.Reprice.Bill11100.checked

theorem done1110 : Size 11 1 0 ∧ Claims Tilt.profit Tilt.tilt 11 1 0 :=
  ⟨boxSize Raw.fitted1110, one_claim full11100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1110

namespace EdenSeven.R11110

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1111 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11110
#print axioms EdenSeven.R11110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11110 : Claim Tilt.profit Tilt.tilt 11 1 1 false :=
  pass (d:=11) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1111 Tilt.data_ok
    Face1111.readyL Face1111.readyR
    EdenSeven.R11110.rightSeal EdenSeven.Reprice.Bill11110.checked

theorem done1111 : Size 11 1 1 ∧ Claims Tilt.profit Tilt.tilt 11 1 1 :=
  ⟨boxSize Raw.fitted1111, one_claim full11110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1111

namespace EdenSeven.R11120

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1112 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11120
#print axioms EdenSeven.R11120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11120 : Claim Tilt.profit Tilt.tilt 11 1 2 false :=
  pass (d:=11) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1112 Tilt.data_ok
    Face1112.readyL Face1112.readyR
    EdenSeven.R11120.rightSeal EdenSeven.Reprice.Bill11120.checked

theorem done1112 : Size 11 1 2 ∧ Claims Tilt.profit Tilt.tilt 11 1 2 :=
  ⟨boxSize Raw.fitted1112, one_claim full11120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1112

namespace EdenSeven.R11130

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1113 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11130
#print axioms EdenSeven.R11130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11130 : Claim Tilt.profit Tilt.tilt 11 1 3 false :=
  pass (d:=11) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1113 Tilt.data_ok
    Face1113.readyL Face1113.readyR
    EdenSeven.R11130.rightSeal EdenSeven.Reprice.Bill11130.checked

theorem done1113 : Size 11 1 3 ∧ Claims Tilt.profit Tilt.tilt 11 1 3 :=
  ⟨boxSize Raw.fitted1113, one_claim full11130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1113

namespace EdenSeven.R11200

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1120 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11200
#print axioms EdenSeven.R11200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11200 : Claim Tilt.profit Tilt.tilt 11 2 0 false :=
  pass (d:=11) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1120 Tilt.data_ok
    Face1120.readyL Face1120.readyR
    EdenSeven.R11200.rightSeal EdenSeven.Reprice.Bill11200.checked

theorem done1120 : Size 11 2 0 ∧ Claims Tilt.profit Tilt.tilt 11 2 0 :=
  ⟨boxSize Raw.fitted1120, one_claim full11200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1120

namespace EdenSeven.R11210

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1121 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11210
#print axioms EdenSeven.R11210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11210 : Claim Tilt.profit Tilt.tilt 11 2 1 false :=
  pass (d:=11) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1121 Tilt.data_ok
    Face1121.readyL Face1121.readyR
    EdenSeven.R11210.rightSeal EdenSeven.Reprice.Bill11210.checked

theorem done1121 : Size 11 2 1 ∧ Claims Tilt.profit Tilt.tilt 11 2 1 :=
  ⟨boxSize Raw.fitted1121, one_claim full11210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1121

namespace EdenSeven.R11220

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1122 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11220
#print axioms EdenSeven.R11220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11220 : Claim Tilt.profit Tilt.tilt 11 2 2 false :=
  pass (d:=11) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1122 Tilt.data_ok
    Face1122.readyL Face1122.readyR
    EdenSeven.R11220.rightSeal EdenSeven.Reprice.Bill11220.checked

theorem done1122 : Size 11 2 2 ∧ Claims Tilt.profit Tilt.tilt 11 2 2 :=
  ⟨boxSize Raw.fitted1122, one_claim full11220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1122

namespace EdenSeven.R11230

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1123 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11230
#print axioms EdenSeven.R11230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11230 : Claim Tilt.profit Tilt.tilt 11 2 3 false :=
  pass (d:=11) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1123 Tilt.data_ok
    Face1123.readyL Face1123.readyR
    EdenSeven.R11230.rightSeal EdenSeven.Reprice.Bill11230.checked

theorem done1123 : Size 11 2 3 ∧ Claims Tilt.profit Tilt.tilt 11 2 3 :=
  ⟨boxSize Raw.fitted1123, one_claim full11230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1123

namespace EdenSeven.R11300

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1130 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11300
#print axioms EdenSeven.R11300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11300 : Claim Tilt.profit Tilt.tilt 11 3 0 false :=
  pass (d:=11) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1130 Tilt.data_ok
    Face1130.readyL Face1130.readyR
    EdenSeven.R11300.rightSeal EdenSeven.Reprice.Bill11300.checked

theorem done1130 : Size 11 3 0 ∧ Claims Tilt.profit Tilt.tilt 11 3 0 :=
  ⟨boxSize Raw.fitted1130, one_claim full11300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1130

namespace EdenSeven.R11310

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1131 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11310
#print axioms EdenSeven.R11310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11310 : Claim Tilt.profit Tilt.tilt 11 3 1 false :=
  pass (d:=11) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1131 Tilt.data_ok
    Face1131.readyL Face1131.readyR
    EdenSeven.R11310.rightSeal EdenSeven.Reprice.Bill11310.checked

theorem done1131 : Size 11 3 1 ∧ Claims Tilt.profit Tilt.tilt 11 3 1 :=
  ⟨boxSize Raw.fitted1131, one_claim full11310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1131

namespace EdenSeven.R11320

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1132 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11320
#print axioms EdenSeven.R11320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11320 : Claim Tilt.profit Tilt.tilt 11 3 2 false :=
  pass (d:=11) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1132 Tilt.data_ok
    Face1132.readyL Face1132.readyR
    EdenSeven.R11320.rightSeal EdenSeven.Reprice.Bill11320.checked

theorem done1132 : Size 11 3 2 ∧ Claims Tilt.profit Tilt.tilt 11 3 2 :=
  ⟨boxSize Raw.fitted1132, one_claim full11320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1132

namespace EdenSeven.R11330

theorem rightSeal : guard forest = true ∧ twin forest book 11 flagR 0 c1133 = true :=
  ⟨clean,region_full colsCount side0to320.valid⟩

end EdenSeven.R11330
#print axioms EdenSeven.R11330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full11330 : Claim Tilt.profit Tilt.tilt 11 3 3 false :=
  pass (d:=11) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1133 Tilt.data_ok
    Face1133.readyL Face1133.readyR
    EdenSeven.R11330.rightSeal EdenSeven.Reprice.Bill11330.checked

theorem done1133 : Size 11 3 3 ∧ Claims Tilt.profit Tilt.tilt 11 3 3 :=
  ⟨boxSize Raw.fitted1133, one_claim full11330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1133

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector11 (m n : ℕ) (h : Raw.central 11 m n) :
    Size 11 m n ∧ Claims Tilt.profit Tilt.tilt 11 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1100
  · exact done1101
  · exact done1102
  · exact done1103
  · exact done1110
  · exact done1111
  · exact done1112
  · exact done1113
  · exact done1120
  · exact done1121
  · exact done1122
  · exact done1123
  · exact done1130
  · exact done1131
  · exact done1132
  · exact done1133

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector11
