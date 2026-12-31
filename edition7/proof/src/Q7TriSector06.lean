import Q7TriLink
import Q7TriSheet0600
import Q7RawFit0600
import Q7SStampA06000
import Q7TriSeal06000
import Q7TriSheet0601
import Q7RawFit0601
import Q7SStampA06010
import Q7TriSeal06010
import Q7TriSheet0602
import Q7RawFit0602
import Q7SStampA06020
import Q7TriSeal06020
import Q7TriSheet0603
import Q7RawFit0603
import Q7SStampA06030
import Q7TriSeal06030
import Q7TriSheet0610
import Q7RawFit0610
import Q7SStampA06100
import Q7TriSeal06100
import Q7TriSheet0611
import Q7RawFit0611
import Q7SStampA06110
import Q7TriSeal06110
import Q7TriSheet0612
import Q7RawFit0612
import Q7SStampA06120
import Q7TriSeal06120
import Q7TriSheet0613
import Q7RawFit0613
import Q7SStampA06130
import Q7TriSeal06130
import Q7TriSheet0620
import Q7RawFit0620
import Q7SStampA06200
import Q7TriSeal06200
import Q7TriSheet0621
import Q7RawFit0621
import Q7SStampA06210
import Q7TriSeal06210
import Q7TriSheet0622
import Q7RawFit0622
import Q7SStampA06220
import Q7TriSeal06220
import Q7TriSheet0623
import Q7RawFit0623
import Q7SStampA06230
import Q7TriSeal06230
import Q7TriSheet0630
import Q7RawFit0630
import Q7SStampA06300
import Q7TriSeal06300
import Q7TriSheet0631
import Q7RawFit0631
import Q7SStampA06310
import Q7TriSeal06310
import Q7TriSheet0632
import Q7RawFit0632
import Q7SStampA06320
import Q7TriSeal06320
import Q7TriSheet0633
import Q7RawFit0633
import Q7SStampA06330
import Q7TriSeal06330

namespace EdenSeven.R06000

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0600 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06000
#print axioms EdenSeven.R06000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06000 : Claim Tilt.profit Tilt.tilt 6 0 0 false :=
  pass (d:=6) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0600 Tilt.data_ok
    Face0600.readyL Face0600.readyR
    EdenSeven.R06000.rightSeal EdenSeven.Reprice.Bill06000.checked

theorem done0600 : Size 6 0 0 ∧ Claims Tilt.profit Tilt.tilt 6 0 0 :=
  ⟨boxSize Raw.fitted0600, one_claim full06000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0600

namespace EdenSeven.R06010

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0601 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06010
#print axioms EdenSeven.R06010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06010 : Claim Tilt.profit Tilt.tilt 6 0 1 false :=
  pass (d:=6) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0601 Tilt.data_ok
    Face0601.readyL Face0601.readyR
    EdenSeven.R06010.rightSeal EdenSeven.Reprice.Bill06010.checked

theorem done0601 : Size 6 0 1 ∧ Claims Tilt.profit Tilt.tilt 6 0 1 :=
  ⟨boxSize Raw.fitted0601, one_claim full06010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0601

namespace EdenSeven.R06020

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0602 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06020
#print axioms EdenSeven.R06020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06020 : Claim Tilt.profit Tilt.tilt 6 0 2 false :=
  pass (d:=6) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0602 Tilt.data_ok
    Face0602.readyL Face0602.readyR
    EdenSeven.R06020.rightSeal EdenSeven.Reprice.Bill06020.checked

theorem done0602 : Size 6 0 2 ∧ Claims Tilt.profit Tilt.tilt 6 0 2 :=
  ⟨boxSize Raw.fitted0602, one_claim full06020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0602

namespace EdenSeven.R06030

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0603 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06030
#print axioms EdenSeven.R06030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06030 : Claim Tilt.profit Tilt.tilt 6 0 3 false :=
  pass (d:=6) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0603 Tilt.data_ok
    Face0603.readyL Face0603.readyR
    EdenSeven.R06030.rightSeal EdenSeven.Reprice.Bill06030.checked

theorem done0603 : Size 6 0 3 ∧ Claims Tilt.profit Tilt.tilt 6 0 3 :=
  ⟨boxSize Raw.fitted0603, one_claim full06030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0603

namespace EdenSeven.R06100

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0610 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06100
#print axioms EdenSeven.R06100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06100 : Claim Tilt.profit Tilt.tilt 6 1 0 false :=
  pass (d:=6) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0610 Tilt.data_ok
    Face0610.readyL Face0610.readyR
    EdenSeven.R06100.rightSeal EdenSeven.Reprice.Bill06100.checked

theorem done0610 : Size 6 1 0 ∧ Claims Tilt.profit Tilt.tilt 6 1 0 :=
  ⟨boxSize Raw.fitted0610, one_claim full06100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0610

namespace EdenSeven.R06110

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0611 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06110
#print axioms EdenSeven.R06110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06110 : Claim Tilt.profit Tilt.tilt 6 1 1 false :=
  pass (d:=6) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0611 Tilt.data_ok
    Face0611.readyL Face0611.readyR
    EdenSeven.R06110.rightSeal EdenSeven.Reprice.Bill06110.checked

theorem done0611 : Size 6 1 1 ∧ Claims Tilt.profit Tilt.tilt 6 1 1 :=
  ⟨boxSize Raw.fitted0611, one_claim full06110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0611

namespace EdenSeven.R06120

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0612 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06120
#print axioms EdenSeven.R06120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06120 : Claim Tilt.profit Tilt.tilt 6 1 2 false :=
  pass (d:=6) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0612 Tilt.data_ok
    Face0612.readyL Face0612.readyR
    EdenSeven.R06120.rightSeal EdenSeven.Reprice.Bill06120.checked

theorem done0612 : Size 6 1 2 ∧ Claims Tilt.profit Tilt.tilt 6 1 2 :=
  ⟨boxSize Raw.fitted0612, one_claim full06120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0612

namespace EdenSeven.R06130

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0613 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06130
#print axioms EdenSeven.R06130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06130 : Claim Tilt.profit Tilt.tilt 6 1 3 false :=
  pass (d:=6) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0613 Tilt.data_ok
    Face0613.readyL Face0613.readyR
    EdenSeven.R06130.rightSeal EdenSeven.Reprice.Bill06130.checked

theorem done0613 : Size 6 1 3 ∧ Claims Tilt.profit Tilt.tilt 6 1 3 :=
  ⟨boxSize Raw.fitted0613, one_claim full06130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0613

namespace EdenSeven.R06200

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0620 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06200
#print axioms EdenSeven.R06200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06200 : Claim Tilt.profit Tilt.tilt 6 2 0 false :=
  pass (d:=6) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0620 Tilt.data_ok
    Face0620.readyL Face0620.readyR
    EdenSeven.R06200.rightSeal EdenSeven.Reprice.Bill06200.checked

theorem done0620 : Size 6 2 0 ∧ Claims Tilt.profit Tilt.tilt 6 2 0 :=
  ⟨boxSize Raw.fitted0620, one_claim full06200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0620

namespace EdenSeven.R06210

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0621 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06210
#print axioms EdenSeven.R06210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06210 : Claim Tilt.profit Tilt.tilt 6 2 1 false :=
  pass (d:=6) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0621 Tilt.data_ok
    Face0621.readyL Face0621.readyR
    EdenSeven.R06210.rightSeal EdenSeven.Reprice.Bill06210.checked

theorem done0621 : Size 6 2 1 ∧ Claims Tilt.profit Tilt.tilt 6 2 1 :=
  ⟨boxSize Raw.fitted0621, one_claim full06210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0621

namespace EdenSeven.R06220

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0622 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06220
#print axioms EdenSeven.R06220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06220 : Claim Tilt.profit Tilt.tilt 6 2 2 false :=
  pass (d:=6) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0622 Tilt.data_ok
    Face0622.readyL Face0622.readyR
    EdenSeven.R06220.rightSeal EdenSeven.Reprice.Bill06220.checked

theorem done0622 : Size 6 2 2 ∧ Claims Tilt.profit Tilt.tilt 6 2 2 :=
  ⟨boxSize Raw.fitted0622, one_claim full06220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0622

namespace EdenSeven.R06230

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0623 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06230
#print axioms EdenSeven.R06230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06230 : Claim Tilt.profit Tilt.tilt 6 2 3 false :=
  pass (d:=6) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0623 Tilt.data_ok
    Face0623.readyL Face0623.readyR
    EdenSeven.R06230.rightSeal EdenSeven.Reprice.Bill06230.checked

theorem done0623 : Size 6 2 3 ∧ Claims Tilt.profit Tilt.tilt 6 2 3 :=
  ⟨boxSize Raw.fitted0623, one_claim full06230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0623

namespace EdenSeven.R06300

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0630 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06300
#print axioms EdenSeven.R06300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06300 : Claim Tilt.profit Tilt.tilt 6 3 0 false :=
  pass (d:=6) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0630 Tilt.data_ok
    Face0630.readyL Face0630.readyR
    EdenSeven.R06300.rightSeal EdenSeven.Reprice.Bill06300.checked

theorem done0630 : Size 6 3 0 ∧ Claims Tilt.profit Tilt.tilt 6 3 0 :=
  ⟨boxSize Raw.fitted0630, one_claim full06300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0630

namespace EdenSeven.R06310

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0631 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06310
#print axioms EdenSeven.R06310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06310 : Claim Tilt.profit Tilt.tilt 6 3 1 false :=
  pass (d:=6) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0631 Tilt.data_ok
    Face0631.readyL Face0631.readyR
    EdenSeven.R06310.rightSeal EdenSeven.Reprice.Bill06310.checked

theorem done0631 : Size 6 3 1 ∧ Claims Tilt.profit Tilt.tilt 6 3 1 :=
  ⟨boxSize Raw.fitted0631, one_claim full06310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0631

namespace EdenSeven.R06320

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0632 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06320
#print axioms EdenSeven.R06320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06320 : Claim Tilt.profit Tilt.tilt 6 3 2 false :=
  pass (d:=6) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0632 Tilt.data_ok
    Face0632.readyL Face0632.readyR
    EdenSeven.R06320.rightSeal EdenSeven.Reprice.Bill06320.checked

theorem done0632 : Size 6 3 2 ∧ Claims Tilt.profit Tilt.tilt 6 3 2 :=
  ⟨boxSize Raw.fitted0632, one_claim full06320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0632

namespace EdenSeven.R06330

theorem rightSeal : guard forest = true ∧ twin forest book 6 flagR 0 c0633 = true :=
  ⟨clean,region_full colsCount side0to300.valid⟩

end EdenSeven.R06330
#print axioms EdenSeven.R06330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full06330 : Claim Tilt.profit Tilt.tilt 6 3 3 false :=
  pass (d:=6) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0633 Tilt.data_ok
    Face0633.readyL Face0633.readyR
    EdenSeven.R06330.rightSeal EdenSeven.Reprice.Bill06330.checked

theorem done0633 : Size 6 3 3 ∧ Claims Tilt.profit Tilt.tilt 6 3 3 :=
  ⟨boxSize Raw.fitted0633, one_claim full06330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0633

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector06 (m n : ℕ) (h : Raw.central 6 m n) :
    Size 6 m n ∧ Claims Tilt.profit Tilt.tilt 6 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0600
  · exact done0601
  · exact done0602
  · exact done0603
  · exact done0610
  · exact done0611
  · exact done0612
  · exact done0613
  · exact done0620
  · exact done0621
  · exact done0622
  · exact done0623
  · exact done0630
  · exact done0631
  · exact done0632
  · exact done0633

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector06
