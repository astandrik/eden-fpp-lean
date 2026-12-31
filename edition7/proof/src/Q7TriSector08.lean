import Q7TriLink
import Q7TriSheet0800
import Q7RawFit0800
import Q7SStampA08000
import Q7TriSeal08000
import Q7TriSheet0801
import Q7RawFit0801
import Q7SStampA08010
import Q7TriSeal08010
import Q7TriSheet0802
import Q7RawFit0802
import Q7SStampA08020
import Q7TriSeal08020
import Q7TriSheet0803
import Q7RawFit0803
import Q7SStampA08030
import Q7TriSeal08030
import Q7TriSheet0810
import Q7RawFit0810
import Q7SStampA08100
import Q7TriSeal08100
import Q7TriSheet0811
import Q7RawFit0811
import Q7SStampA08110
import Q7TriSeal08110
import Q7TriSheet0812
import Q7RawFit0812
import Q7SStampA08120
import Q7TriSeal08120
import Q7TriSheet0813
import Q7RawFit0813
import Q7SStampA08130
import Q7TriSeal08130
import Q7TriSheet0820
import Q7RawFit0820
import Q7SStampA08200
import Q7TriSeal08200
import Q7TriSheet0821
import Q7RawFit0821
import Q7SStampA08210
import Q7TriSeal08210
import Q7TriSheet0822
import Q7RawFit0822
import Q7SStampA08220
import Q7TriSeal08220
import Q7TriSheet0823
import Q7RawFit0823
import Q7SStampA08230
import Q7TriSeal08230
import Q7TriSheet0830
import Q7RawFit0830
import Q7SStampA08300
import Q7TriSeal08300
import Q7TriSheet0831
import Q7RawFit0831
import Q7SStampA08310
import Q7TriSeal08310
import Q7TriSheet0832
import Q7RawFit0832
import Q7SStampA08320
import Q7TriSeal08320
import Q7TriSheet0833
import Q7RawFit0833
import Q7SStampA08330
import Q7TriSeal08330

namespace EdenSeven.R08000

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0800 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08000
#print axioms EdenSeven.R08000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08000 : Claim Tilt.profit Tilt.tilt 8 0 0 false :=
  pass (d:=8) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0800 Tilt.data_ok
    Face0800.readyL Face0800.readyR
    EdenSeven.R08000.rightSeal EdenSeven.Reprice.Bill08000.checked

theorem done0800 : Size 8 0 0 ∧ Claims Tilt.profit Tilt.tilt 8 0 0 :=
  ⟨boxSize Raw.fitted0800, one_claim full08000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0800

namespace EdenSeven.R08010

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0801 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08010
#print axioms EdenSeven.R08010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08010 : Claim Tilt.profit Tilt.tilt 8 0 1 false :=
  pass (d:=8) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0801 Tilt.data_ok
    Face0801.readyL Face0801.readyR
    EdenSeven.R08010.rightSeal EdenSeven.Reprice.Bill08010.checked

theorem done0801 : Size 8 0 1 ∧ Claims Tilt.profit Tilt.tilt 8 0 1 :=
  ⟨boxSize Raw.fitted0801, one_claim full08010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0801

namespace EdenSeven.R08020

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0802 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08020
#print axioms EdenSeven.R08020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08020 : Claim Tilt.profit Tilt.tilt 8 0 2 false :=
  pass (d:=8) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0802 Tilt.data_ok
    Face0802.readyL Face0802.readyR
    EdenSeven.R08020.rightSeal EdenSeven.Reprice.Bill08020.checked

theorem done0802 : Size 8 0 2 ∧ Claims Tilt.profit Tilt.tilt 8 0 2 :=
  ⟨boxSize Raw.fitted0802, one_claim full08020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0802

namespace EdenSeven.R08030

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0803 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08030
#print axioms EdenSeven.R08030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08030 : Claim Tilt.profit Tilt.tilt 8 0 3 false :=
  pass (d:=8) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0803 Tilt.data_ok
    Face0803.readyL Face0803.readyR
    EdenSeven.R08030.rightSeal EdenSeven.Reprice.Bill08030.checked

theorem done0803 : Size 8 0 3 ∧ Claims Tilt.profit Tilt.tilt 8 0 3 :=
  ⟨boxSize Raw.fitted0803, one_claim full08030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0803

namespace EdenSeven.R08100

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0810 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08100
#print axioms EdenSeven.R08100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08100 : Claim Tilt.profit Tilt.tilt 8 1 0 false :=
  pass (d:=8) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0810 Tilt.data_ok
    Face0810.readyL Face0810.readyR
    EdenSeven.R08100.rightSeal EdenSeven.Reprice.Bill08100.checked

theorem done0810 : Size 8 1 0 ∧ Claims Tilt.profit Tilt.tilt 8 1 0 :=
  ⟨boxSize Raw.fitted0810, one_claim full08100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0810

namespace EdenSeven.R08110

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0811 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08110
#print axioms EdenSeven.R08110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08110 : Claim Tilt.profit Tilt.tilt 8 1 1 false :=
  pass (d:=8) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0811 Tilt.data_ok
    Face0811.readyL Face0811.readyR
    EdenSeven.R08110.rightSeal EdenSeven.Reprice.Bill08110.checked

theorem done0811 : Size 8 1 1 ∧ Claims Tilt.profit Tilt.tilt 8 1 1 :=
  ⟨boxSize Raw.fitted0811, one_claim full08110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0811

namespace EdenSeven.R08120

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0812 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08120
#print axioms EdenSeven.R08120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08120 : Claim Tilt.profit Tilt.tilt 8 1 2 false :=
  pass (d:=8) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0812 Tilt.data_ok
    Face0812.readyL Face0812.readyR
    EdenSeven.R08120.rightSeal EdenSeven.Reprice.Bill08120.checked

theorem done0812 : Size 8 1 2 ∧ Claims Tilt.profit Tilt.tilt 8 1 2 :=
  ⟨boxSize Raw.fitted0812, one_claim full08120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0812

namespace EdenSeven.R08130

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0813 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08130
#print axioms EdenSeven.R08130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08130 : Claim Tilt.profit Tilt.tilt 8 1 3 false :=
  pass (d:=8) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0813 Tilt.data_ok
    Face0813.readyL Face0813.readyR
    EdenSeven.R08130.rightSeal EdenSeven.Reprice.Bill08130.checked

theorem done0813 : Size 8 1 3 ∧ Claims Tilt.profit Tilt.tilt 8 1 3 :=
  ⟨boxSize Raw.fitted0813, one_claim full08130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0813

namespace EdenSeven.R08200

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0820 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08200
#print axioms EdenSeven.R08200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08200 : Claim Tilt.profit Tilt.tilt 8 2 0 false :=
  pass (d:=8) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0820 Tilt.data_ok
    Face0820.readyL Face0820.readyR
    EdenSeven.R08200.rightSeal EdenSeven.Reprice.Bill08200.checked

theorem done0820 : Size 8 2 0 ∧ Claims Tilt.profit Tilt.tilt 8 2 0 :=
  ⟨boxSize Raw.fitted0820, one_claim full08200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0820

namespace EdenSeven.R08210

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0821 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08210
#print axioms EdenSeven.R08210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08210 : Claim Tilt.profit Tilt.tilt 8 2 1 false :=
  pass (d:=8) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0821 Tilt.data_ok
    Face0821.readyL Face0821.readyR
    EdenSeven.R08210.rightSeal EdenSeven.Reprice.Bill08210.checked

theorem done0821 : Size 8 2 1 ∧ Claims Tilt.profit Tilt.tilt 8 2 1 :=
  ⟨boxSize Raw.fitted0821, one_claim full08210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0821

namespace EdenSeven.R08220

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0822 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08220
#print axioms EdenSeven.R08220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08220 : Claim Tilt.profit Tilt.tilt 8 2 2 false :=
  pass (d:=8) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0822 Tilt.data_ok
    Face0822.readyL Face0822.readyR
    EdenSeven.R08220.rightSeal EdenSeven.Reprice.Bill08220.checked

theorem done0822 : Size 8 2 2 ∧ Claims Tilt.profit Tilt.tilt 8 2 2 :=
  ⟨boxSize Raw.fitted0822, one_claim full08220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0822

namespace EdenSeven.R08230

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0823 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08230
#print axioms EdenSeven.R08230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08230 : Claim Tilt.profit Tilt.tilt 8 2 3 false :=
  pass (d:=8) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0823 Tilt.data_ok
    Face0823.readyL Face0823.readyR
    EdenSeven.R08230.rightSeal EdenSeven.Reprice.Bill08230.checked

theorem done0823 : Size 8 2 3 ∧ Claims Tilt.profit Tilt.tilt 8 2 3 :=
  ⟨boxSize Raw.fitted0823, one_claim full08230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0823

namespace EdenSeven.R08300

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0830 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08300
#print axioms EdenSeven.R08300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08300 : Claim Tilt.profit Tilt.tilt 8 3 0 false :=
  pass (d:=8) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0830 Tilt.data_ok
    Face0830.readyL Face0830.readyR
    EdenSeven.R08300.rightSeal EdenSeven.Reprice.Bill08300.checked

theorem done0830 : Size 8 3 0 ∧ Claims Tilt.profit Tilt.tilt 8 3 0 :=
  ⟨boxSize Raw.fitted0830, one_claim full08300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0830

namespace EdenSeven.R08310

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0831 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08310
#print axioms EdenSeven.R08310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08310 : Claim Tilt.profit Tilt.tilt 8 3 1 false :=
  pass (d:=8) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0831 Tilt.data_ok
    Face0831.readyL Face0831.readyR
    EdenSeven.R08310.rightSeal EdenSeven.Reprice.Bill08310.checked

theorem done0831 : Size 8 3 1 ∧ Claims Tilt.profit Tilt.tilt 8 3 1 :=
  ⟨boxSize Raw.fitted0831, one_claim full08310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0831

namespace EdenSeven.R08320

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0832 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08320
#print axioms EdenSeven.R08320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08320 : Claim Tilt.profit Tilt.tilt 8 3 2 false :=
  pass (d:=8) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0832 Tilt.data_ok
    Face0832.readyL Face0832.readyR
    EdenSeven.R08320.rightSeal EdenSeven.Reprice.Bill08320.checked

theorem done0832 : Size 8 3 2 ∧ Claims Tilt.profit Tilt.tilt 8 3 2 :=
  ⟨boxSize Raw.fitted0832, one_claim full08320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0832

namespace EdenSeven.R08330

theorem rightSeal : guard forest = true ∧ twin forest book 8 flagR 0 c0833 = true :=
  ⟨clean,region_full colsCount side0to308.valid⟩

end EdenSeven.R08330
#print axioms EdenSeven.R08330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full08330 : Claim Tilt.profit Tilt.tilt 8 3 3 false :=
  pass (d:=8) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0833 Tilt.data_ok
    Face0833.readyL Face0833.readyR
    EdenSeven.R08330.rightSeal EdenSeven.Reprice.Bill08330.checked

theorem done0833 : Size 8 3 3 ∧ Claims Tilt.profit Tilt.tilt 8 3 3 :=
  ⟨boxSize Raw.fitted0833, one_claim full08330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0833

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector08 (m n : ℕ) (h : Raw.central 8 m n) :
    Size 8 m n ∧ Claims Tilt.profit Tilt.tilt 8 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0800
  · exact done0801
  · exact done0802
  · exact done0803
  · exact done0810
  · exact done0811
  · exact done0812
  · exact done0813
  · exact done0820
  · exact done0821
  · exact done0822
  · exact done0823
  · exact done0830
  · exact done0831
  · exact done0832
  · exact done0833

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector08
