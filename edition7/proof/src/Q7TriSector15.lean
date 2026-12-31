import Q7TriLink
import Q7TriSheet1500
import Q7RawFit1500
import Q7SStampA15000
import Q7TriSeal15000
import Q7TriSheet1501
import Q7RawFit1501
import Q7SStampA15010
import Q7TriSeal15010
import Q7TriSheet1502
import Q7RawFit1502
import Q7SStampA15020
import Q7TriSeal15020
import Q7TriSheet1503
import Q7RawFit1503
import Q7SStampA15030
import Q7TriSeal15030
import Q7TriSheet1510
import Q7RawFit1510
import Q7SStampA15100
import Q7TriSeal15100
import Q7TriSheet1511
import Q7RawFit1511
import Q7SStampA15110
import Q7TriSeal15110
import Q7TriSheet1512
import Q7RawFit1512
import Q7SStampA15120
import Q7TriSeal15120
import Q7TriSheet1513
import Q7RawFit1513
import Q7SStampA15130
import Q7TriSeal15130
import Q7TriSheet1520
import Q7RawFit1520
import Q7SStampA15200
import Q7TriSeal15200
import Q7TriSheet1521
import Q7RawFit1521
import Q7SStampA15210
import Q7TriSeal15210
import Q7TriSheet1522
import Q7RawFit1522
import Q7SStampA15220
import Q7TriSeal15220
import Q7TriSheet1523
import Q7RawFit1523
import Q7SStampA15230
import Q7TriSeal15230
import Q7TriSheet1530
import Q7RawFit1530
import Q7SStampA15300
import Q7TriSeal15300
import Q7TriSheet1531
import Q7RawFit1531
import Q7SStampA15310
import Q7TriSeal15310
import Q7TriSheet1532
import Q7RawFit1532
import Q7SStampA15320
import Q7TriSeal15320
import Q7TriSheet1533
import Q7RawFit1533
import Q7SStampA15330
import Q7TriSeal15330

namespace EdenSeven.R15000

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1500 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15000
#print axioms EdenSeven.R15000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15000 : Claim Tilt.profit Tilt.tilt 15 0 0 false :=
  pass (d:=15) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1500 Tilt.data_ok
    Face1500.readyL Face1500.readyR
    EdenSeven.R15000.rightSeal EdenSeven.Reprice.Bill15000.checked

theorem done1500 : Size 15 0 0 ∧ Claims Tilt.profit Tilt.tilt 15 0 0 :=
  ⟨boxSize Raw.fitted1500, one_claim full15000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1500

namespace EdenSeven.R15010

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1501 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15010
#print axioms EdenSeven.R15010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15010 : Claim Tilt.profit Tilt.tilt 15 0 1 false :=
  pass (d:=15) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1501 Tilt.data_ok
    Face1501.readyL Face1501.readyR
    EdenSeven.R15010.rightSeal EdenSeven.Reprice.Bill15010.checked

theorem done1501 : Size 15 0 1 ∧ Claims Tilt.profit Tilt.tilt 15 0 1 :=
  ⟨boxSize Raw.fitted1501, one_claim full15010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1501

namespace EdenSeven.R15020

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1502 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15020
#print axioms EdenSeven.R15020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15020 : Claim Tilt.profit Tilt.tilt 15 0 2 false :=
  pass (d:=15) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1502 Tilt.data_ok
    Face1502.readyL Face1502.readyR
    EdenSeven.R15020.rightSeal EdenSeven.Reprice.Bill15020.checked

theorem done1502 : Size 15 0 2 ∧ Claims Tilt.profit Tilt.tilt 15 0 2 :=
  ⟨boxSize Raw.fitted1502, one_claim full15020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1502

namespace EdenSeven.R15030

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1503 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15030
#print axioms EdenSeven.R15030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15030 : Claim Tilt.profit Tilt.tilt 15 0 3 false :=
  pass (d:=15) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1503 Tilt.data_ok
    Face1503.readyL Face1503.readyR
    EdenSeven.R15030.rightSeal EdenSeven.Reprice.Bill15030.checked

theorem done1503 : Size 15 0 3 ∧ Claims Tilt.profit Tilt.tilt 15 0 3 :=
  ⟨boxSize Raw.fitted1503, one_claim full15030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1503

namespace EdenSeven.R15100

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1510 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15100
#print axioms EdenSeven.R15100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15100 : Claim Tilt.profit Tilt.tilt 15 1 0 false :=
  pass (d:=15) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1510 Tilt.data_ok
    Face1510.readyL Face1510.readyR
    EdenSeven.R15100.rightSeal EdenSeven.Reprice.Bill15100.checked

theorem done1510 : Size 15 1 0 ∧ Claims Tilt.profit Tilt.tilt 15 1 0 :=
  ⟨boxSize Raw.fitted1510, one_claim full15100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1510

namespace EdenSeven.R15110

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1511 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15110
#print axioms EdenSeven.R15110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15110 : Claim Tilt.profit Tilt.tilt 15 1 1 false :=
  pass (d:=15) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1511 Tilt.data_ok
    Face1511.readyL Face1511.readyR
    EdenSeven.R15110.rightSeal EdenSeven.Reprice.Bill15110.checked

theorem done1511 : Size 15 1 1 ∧ Claims Tilt.profit Tilt.tilt 15 1 1 :=
  ⟨boxSize Raw.fitted1511, one_claim full15110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1511

namespace EdenSeven.R15120

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1512 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15120
#print axioms EdenSeven.R15120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15120 : Claim Tilt.profit Tilt.tilt 15 1 2 false :=
  pass (d:=15) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1512 Tilt.data_ok
    Face1512.readyL Face1512.readyR
    EdenSeven.R15120.rightSeal EdenSeven.Reprice.Bill15120.checked

theorem done1512 : Size 15 1 2 ∧ Claims Tilt.profit Tilt.tilt 15 1 2 :=
  ⟨boxSize Raw.fitted1512, one_claim full15120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1512

namespace EdenSeven.R15130

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1513 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15130
#print axioms EdenSeven.R15130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15130 : Claim Tilt.profit Tilt.tilt 15 1 3 false :=
  pass (d:=15) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1513 Tilt.data_ok
    Face1513.readyL Face1513.readyR
    EdenSeven.R15130.rightSeal EdenSeven.Reprice.Bill15130.checked

theorem done1513 : Size 15 1 3 ∧ Claims Tilt.profit Tilt.tilt 15 1 3 :=
  ⟨boxSize Raw.fitted1513, one_claim full15130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1513

namespace EdenSeven.R15200

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1520 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15200
#print axioms EdenSeven.R15200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15200 : Claim Tilt.profit Tilt.tilt 15 2 0 false :=
  pass (d:=15) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1520 Tilt.data_ok
    Face1520.readyL Face1520.readyR
    EdenSeven.R15200.rightSeal EdenSeven.Reprice.Bill15200.checked

theorem done1520 : Size 15 2 0 ∧ Claims Tilt.profit Tilt.tilt 15 2 0 :=
  ⟨boxSize Raw.fitted1520, one_claim full15200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1520

namespace EdenSeven.R15210

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1521 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15210
#print axioms EdenSeven.R15210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15210 : Claim Tilt.profit Tilt.tilt 15 2 1 false :=
  pass (d:=15) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1521 Tilt.data_ok
    Face1521.readyL Face1521.readyR
    EdenSeven.R15210.rightSeal EdenSeven.Reprice.Bill15210.checked

theorem done1521 : Size 15 2 1 ∧ Claims Tilt.profit Tilt.tilt 15 2 1 :=
  ⟨boxSize Raw.fitted1521, one_claim full15210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1521

namespace EdenSeven.R15220

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1522 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15220
#print axioms EdenSeven.R15220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15220 : Claim Tilt.profit Tilt.tilt 15 2 2 false :=
  pass (d:=15) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1522 Tilt.data_ok
    Face1522.readyL Face1522.readyR
    EdenSeven.R15220.rightSeal EdenSeven.Reprice.Bill15220.checked

theorem done1522 : Size 15 2 2 ∧ Claims Tilt.profit Tilt.tilt 15 2 2 :=
  ⟨boxSize Raw.fitted1522, one_claim full15220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1522

namespace EdenSeven.R15230

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1523 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15230
#print axioms EdenSeven.R15230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15230 : Claim Tilt.profit Tilt.tilt 15 2 3 false :=
  pass (d:=15) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1523 Tilt.data_ok
    Face1523.readyL Face1523.readyR
    EdenSeven.R15230.rightSeal EdenSeven.Reprice.Bill15230.checked

theorem done1523 : Size 15 2 3 ∧ Claims Tilt.profit Tilt.tilt 15 2 3 :=
  ⟨boxSize Raw.fitted1523, one_claim full15230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1523

namespace EdenSeven.R15300

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1530 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15300
#print axioms EdenSeven.R15300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15300 : Claim Tilt.profit Tilt.tilt 15 3 0 false :=
  pass (d:=15) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1530 Tilt.data_ok
    Face1530.readyL Face1530.readyR
    EdenSeven.R15300.rightSeal EdenSeven.Reprice.Bill15300.checked

theorem done1530 : Size 15 3 0 ∧ Claims Tilt.profit Tilt.tilt 15 3 0 :=
  ⟨boxSize Raw.fitted1530, one_claim full15300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1530

namespace EdenSeven.R15310

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1531 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15310
#print axioms EdenSeven.R15310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15310 : Claim Tilt.profit Tilt.tilt 15 3 1 false :=
  pass (d:=15) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1531 Tilt.data_ok
    Face1531.readyL Face1531.readyR
    EdenSeven.R15310.rightSeal EdenSeven.Reprice.Bill15310.checked

theorem done1531 : Size 15 3 1 ∧ Claims Tilt.profit Tilt.tilt 15 3 1 :=
  ⟨boxSize Raw.fitted1531, one_claim full15310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1531

namespace EdenSeven.R15320

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1532 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15320
#print axioms EdenSeven.R15320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15320 : Claim Tilt.profit Tilt.tilt 15 3 2 false :=
  pass (d:=15) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1532 Tilt.data_ok
    Face1532.readyL Face1532.readyR
    EdenSeven.R15320.rightSeal EdenSeven.Reprice.Bill15320.checked

theorem done1532 : Size 15 3 2 ∧ Claims Tilt.profit Tilt.tilt 15 3 2 :=
  ⟨boxSize Raw.fitted1532, one_claim full15320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1532

namespace EdenSeven.R15330

theorem rightSeal : guard forest = true ∧ twin forest book 15 flagR 0 c1533 = true :=
  ⟨clean,region_full colsCount side0to336.valid⟩

end EdenSeven.R15330
#print axioms EdenSeven.R15330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full15330 : Claim Tilt.profit Tilt.tilt 15 3 3 false :=
  pass (d:=15) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1533 Tilt.data_ok
    Face1533.readyL Face1533.readyR
    EdenSeven.R15330.rightSeal EdenSeven.Reprice.Bill15330.checked

theorem done1533 : Size 15 3 3 ∧ Claims Tilt.profit Tilt.tilt 15 3 3 :=
  ⟨boxSize Raw.fitted1533, one_claim full15330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1533

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector15 (m n : ℕ) (h : Raw.central 15 m n) :
    Size 15 m n ∧ Claims Tilt.profit Tilt.tilt 15 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1500
  · exact done1501
  · exact done1502
  · exact done1503
  · exact done1510
  · exact done1511
  · exact done1512
  · exact done1513
  · exact done1520
  · exact done1521
  · exact done1522
  · exact done1523
  · exact done1530
  · exact done1531
  · exact done1532
  · exact done1533

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector15
