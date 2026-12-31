import Q7TriLink
import Q7TriSheet0500
import Q7RawFit0500
import Q7SStampA05000
import Q7TriSeal05000
import Q7TriSheet0501
import Q7RawFit0501
import Q7SStampA05010
import Q7TriSeal05010
import Q7TriSheet0502
import Q7RawFit0502
import Q7SStampA05020
import Q7TriSeal05020
import Q7TriSheet0503
import Q7RawFit0503
import Q7SStampA05030
import Q7TriSeal05030
import Q7TriSheet0510
import Q7RawFit0510
import Q7SStampA05100
import Q7TriSeal05100
import Q7TriSheet0511
import Q7RawFit0511
import Q7SStampA05110
import Q7TriSeal05110
import Q7TriSheet0512
import Q7RawFit0512
import Q7SStampA05120
import Q7TriSeal05120
import Q7TriSheet0513
import Q7RawFit0513
import Q7SStampA05130
import Q7TriSeal05130
import Q7TriSheet0520
import Q7RawFit0520
import Q7SStampA05200
import Q7TriSeal05200
import Q7TriSheet0521
import Q7RawFit0521
import Q7SStampA05210
import Q7TriSeal05210
import Q7TriSheet0522
import Q7RawFit0522
import Q7SStampA05220
import Q7TriSeal05220
import Q7TriSheet0523
import Q7RawFit0523
import Q7SStampA05230
import Q7TriSeal05230
import Q7TriSheet0530
import Q7RawFit0530
import Q7SStampA05300
import Q7TriSeal05300
import Q7TriSheet0531
import Q7RawFit0531
import Q7SStampA05310
import Q7TriSeal05310
import Q7TriSheet0532
import Q7RawFit0532
import Q7SStampA05320
import Q7TriSeal05320
import Q7TriSheet0533
import Q7RawFit0533
import Q7SStampA05330
import Q7TriSeal05330

namespace EdenSeven.R05000

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0500 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05000
#print axioms EdenSeven.R05000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05000 : Claim Tilt.profit Tilt.tilt 5 0 0 false :=
  pass (d:=5) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0500 Tilt.data_ok
    Face0500.readyL Face0500.readyR
    EdenSeven.R05000.rightSeal EdenSeven.Reprice.Bill05000.checked

theorem done0500 : Size 5 0 0 ∧ Claims Tilt.profit Tilt.tilt 5 0 0 :=
  ⟨boxSize Raw.fitted0500, one_claim full05000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0500

namespace EdenSeven.R05010

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0501 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05010
#print axioms EdenSeven.R05010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05010 : Claim Tilt.profit Tilt.tilt 5 0 1 false :=
  pass (d:=5) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0501 Tilt.data_ok
    Face0501.readyL Face0501.readyR
    EdenSeven.R05010.rightSeal EdenSeven.Reprice.Bill05010.checked

theorem done0501 : Size 5 0 1 ∧ Claims Tilt.profit Tilt.tilt 5 0 1 :=
  ⟨boxSize Raw.fitted0501, one_claim full05010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0501

namespace EdenSeven.R05020

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0502 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05020
#print axioms EdenSeven.R05020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05020 : Claim Tilt.profit Tilt.tilt 5 0 2 false :=
  pass (d:=5) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0502 Tilt.data_ok
    Face0502.readyL Face0502.readyR
    EdenSeven.R05020.rightSeal EdenSeven.Reprice.Bill05020.checked

theorem done0502 : Size 5 0 2 ∧ Claims Tilt.profit Tilt.tilt 5 0 2 :=
  ⟨boxSize Raw.fitted0502, one_claim full05020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0502

namespace EdenSeven.R05030

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0503 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05030
#print axioms EdenSeven.R05030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05030 : Claim Tilt.profit Tilt.tilt 5 0 3 false :=
  pass (d:=5) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0503 Tilt.data_ok
    Face0503.readyL Face0503.readyR
    EdenSeven.R05030.rightSeal EdenSeven.Reprice.Bill05030.checked

theorem done0503 : Size 5 0 3 ∧ Claims Tilt.profit Tilt.tilt 5 0 3 :=
  ⟨boxSize Raw.fitted0503, one_claim full05030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0503

namespace EdenSeven.R05100

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0510 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05100
#print axioms EdenSeven.R05100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05100 : Claim Tilt.profit Tilt.tilt 5 1 0 false :=
  pass (d:=5) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0510 Tilt.data_ok
    Face0510.readyL Face0510.readyR
    EdenSeven.R05100.rightSeal EdenSeven.Reprice.Bill05100.checked

theorem done0510 : Size 5 1 0 ∧ Claims Tilt.profit Tilt.tilt 5 1 0 :=
  ⟨boxSize Raw.fitted0510, one_claim full05100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0510

namespace EdenSeven.R05110

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0511 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05110
#print axioms EdenSeven.R05110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05110 : Claim Tilt.profit Tilt.tilt 5 1 1 false :=
  pass (d:=5) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0511 Tilt.data_ok
    Face0511.readyL Face0511.readyR
    EdenSeven.R05110.rightSeal EdenSeven.Reprice.Bill05110.checked

theorem done0511 : Size 5 1 1 ∧ Claims Tilt.profit Tilt.tilt 5 1 1 :=
  ⟨boxSize Raw.fitted0511, one_claim full05110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0511

namespace EdenSeven.R05120

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0512 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05120
#print axioms EdenSeven.R05120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05120 : Claim Tilt.profit Tilt.tilt 5 1 2 false :=
  pass (d:=5) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0512 Tilt.data_ok
    Face0512.readyL Face0512.readyR
    EdenSeven.R05120.rightSeal EdenSeven.Reprice.Bill05120.checked

theorem done0512 : Size 5 1 2 ∧ Claims Tilt.profit Tilt.tilt 5 1 2 :=
  ⟨boxSize Raw.fitted0512, one_claim full05120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0512

namespace EdenSeven.R05130

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0513 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05130
#print axioms EdenSeven.R05130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05130 : Claim Tilt.profit Tilt.tilt 5 1 3 false :=
  pass (d:=5) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0513 Tilt.data_ok
    Face0513.readyL Face0513.readyR
    EdenSeven.R05130.rightSeal EdenSeven.Reprice.Bill05130.checked

theorem done0513 : Size 5 1 3 ∧ Claims Tilt.profit Tilt.tilt 5 1 3 :=
  ⟨boxSize Raw.fitted0513, one_claim full05130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0513

namespace EdenSeven.R05200

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0520 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05200
#print axioms EdenSeven.R05200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05200 : Claim Tilt.profit Tilt.tilt 5 2 0 false :=
  pass (d:=5) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0520 Tilt.data_ok
    Face0520.readyL Face0520.readyR
    EdenSeven.R05200.rightSeal EdenSeven.Reprice.Bill05200.checked

theorem done0520 : Size 5 2 0 ∧ Claims Tilt.profit Tilt.tilt 5 2 0 :=
  ⟨boxSize Raw.fitted0520, one_claim full05200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0520

namespace EdenSeven.R05210

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0521 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05210
#print axioms EdenSeven.R05210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05210 : Claim Tilt.profit Tilt.tilt 5 2 1 false :=
  pass (d:=5) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0521 Tilt.data_ok
    Face0521.readyL Face0521.readyR
    EdenSeven.R05210.rightSeal EdenSeven.Reprice.Bill05210.checked

theorem done0521 : Size 5 2 1 ∧ Claims Tilt.profit Tilt.tilt 5 2 1 :=
  ⟨boxSize Raw.fitted0521, one_claim full05210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0521

namespace EdenSeven.R05220

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0522 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05220
#print axioms EdenSeven.R05220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05220 : Claim Tilt.profit Tilt.tilt 5 2 2 false :=
  pass (d:=5) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0522 Tilt.data_ok
    Face0522.readyL Face0522.readyR
    EdenSeven.R05220.rightSeal EdenSeven.Reprice.Bill05220.checked

theorem done0522 : Size 5 2 2 ∧ Claims Tilt.profit Tilt.tilt 5 2 2 :=
  ⟨boxSize Raw.fitted0522, one_claim full05220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0522

namespace EdenSeven.R05230

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0523 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05230
#print axioms EdenSeven.R05230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05230 : Claim Tilt.profit Tilt.tilt 5 2 3 false :=
  pass (d:=5) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0523 Tilt.data_ok
    Face0523.readyL Face0523.readyR
    EdenSeven.R05230.rightSeal EdenSeven.Reprice.Bill05230.checked

theorem done0523 : Size 5 2 3 ∧ Claims Tilt.profit Tilt.tilt 5 2 3 :=
  ⟨boxSize Raw.fitted0523, one_claim full05230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0523

namespace EdenSeven.R05300

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0530 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05300
#print axioms EdenSeven.R05300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05300 : Claim Tilt.profit Tilt.tilt 5 3 0 false :=
  pass (d:=5) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0530 Tilt.data_ok
    Face0530.readyL Face0530.readyR
    EdenSeven.R05300.rightSeal EdenSeven.Reprice.Bill05300.checked

theorem done0530 : Size 5 3 0 ∧ Claims Tilt.profit Tilt.tilt 5 3 0 :=
  ⟨boxSize Raw.fitted0530, one_claim full05300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0530

namespace EdenSeven.R05310

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0531 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05310
#print axioms EdenSeven.R05310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05310 : Claim Tilt.profit Tilt.tilt 5 3 1 false :=
  pass (d:=5) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0531 Tilt.data_ok
    Face0531.readyL Face0531.readyR
    EdenSeven.R05310.rightSeal EdenSeven.Reprice.Bill05310.checked

theorem done0531 : Size 5 3 1 ∧ Claims Tilt.profit Tilt.tilt 5 3 1 :=
  ⟨boxSize Raw.fitted0531, one_claim full05310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0531

namespace EdenSeven.R05320

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0532 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05320
#print axioms EdenSeven.R05320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05320 : Claim Tilt.profit Tilt.tilt 5 3 2 false :=
  pass (d:=5) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0532 Tilt.data_ok
    Face0532.readyL Face0532.readyR
    EdenSeven.R05320.rightSeal EdenSeven.Reprice.Bill05320.checked

theorem done0532 : Size 5 3 2 ∧ Claims Tilt.profit Tilt.tilt 5 3 2 :=
  ⟨boxSize Raw.fitted0532, one_claim full05320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0532

namespace EdenSeven.R05330

theorem rightSeal : guard forest = true ∧ twin forest book 5 flagR 0 c0533 = true :=
  ⟨clean,region_full colsCount side0to296.valid⟩

end EdenSeven.R05330
#print axioms EdenSeven.R05330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full05330 : Claim Tilt.profit Tilt.tilt 5 3 3 false :=
  pass (d:=5) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0533 Tilt.data_ok
    Face0533.readyL Face0533.readyR
    EdenSeven.R05330.rightSeal EdenSeven.Reprice.Bill05330.checked

theorem done0533 : Size 5 3 3 ∧ Claims Tilt.profit Tilt.tilt 5 3 3 :=
  ⟨boxSize Raw.fitted0533, one_claim full05330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0533

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector05 (m n : ℕ) (h : Raw.central 5 m n) :
    Size 5 m n ∧ Claims Tilt.profit Tilt.tilt 5 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0500
  · exact done0501
  · exact done0502
  · exact done0503
  · exact done0510
  · exact done0511
  · exact done0512
  · exact done0513
  · exact done0520
  · exact done0521
  · exact done0522
  · exact done0523
  · exact done0530
  · exact done0531
  · exact done0532
  · exact done0533

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector05
