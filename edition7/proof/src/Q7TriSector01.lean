import Q7TriLink
import Q7TriSheet0100
import Q7RawFit0100
import Q7SStampA01000
import Q7TriSeal01000
import Q7TriSheet0101
import Q7RawFit0101
import Q7SStampA01010
import Q7TriSeal01010
import Q7TriSheet0102
import Q7RawFit0102
import Q7SStampA01020
import Q7TriSeal01020
import Q7TriSheet0103
import Q7RawFit0103
import Q7SStampA01030
import Q7TriSeal01030
import Q7TriSheet0110
import Q7RawFit0110
import Q7SStampA01100
import Q7TriSeal01100
import Q7TriSheet0111
import Q7RawFit0111
import Q7SStampA01110
import Q7TriSeal01110
import Q7TriSheet0112
import Q7RawFit0112
import Q7SStampA01120
import Q7TriSeal01120
import Q7TriSheet0113
import Q7RawFit0113
import Q7SStampA01130
import Q7TriSeal01130
import Q7TriSheet0120
import Q7RawFit0120
import Q7SStampA01200
import Q7TriSeal01200
import Q7TriSheet0121
import Q7RawFit0121
import Q7SStampA01210
import Q7TriSeal01210
import Q7TriSheet0122
import Q7RawFit0122
import Q7SStampA01220
import Q7TriSeal01220
import Q7TriSheet0123
import Q7RawFit0123
import Q7SStampA01230
import Q7TriSeal01230
import Q7TriSheet0130
import Q7RawFit0130
import Q7SStampA01300
import Q7TriSeal01300
import Q7TriSheet0131
import Q7RawFit0131
import Q7SStampA01310
import Q7TriSeal01310
import Q7TriSheet0132
import Q7RawFit0132
import Q7SStampA01320
import Q7TriSeal01320
import Q7TriSheet0133
import Q7RawFit0133
import Q7SStampA01330
import Q7TriSeal01330

namespace EdenSeven.R01000

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0100 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01000
#print axioms EdenSeven.R01000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01000 : Claim Tilt.profit Tilt.tilt 1 0 0 false :=
  pass (d:=1) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0100 Tilt.data_ok
    Face0100.readyL Face0100.readyR
    EdenSeven.R01000.rightSeal EdenSeven.Reprice.Bill01000.checked

theorem done0100 : Size 1 0 0 ∧ Claims Tilt.profit Tilt.tilt 1 0 0 :=
  ⟨boxSize Raw.fitted0100, one_claim full01000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0100

namespace EdenSeven.R01010

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0101 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01010
#print axioms EdenSeven.R01010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01010 : Claim Tilt.profit Tilt.tilt 1 0 1 false :=
  pass (d:=1) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0101 Tilt.data_ok
    Face0101.readyL Face0101.readyR
    EdenSeven.R01010.rightSeal EdenSeven.Reprice.Bill01010.checked

theorem done0101 : Size 1 0 1 ∧ Claims Tilt.profit Tilt.tilt 1 0 1 :=
  ⟨boxSize Raw.fitted0101, one_claim full01010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0101

namespace EdenSeven.R01020

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0102 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01020
#print axioms EdenSeven.R01020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01020 : Claim Tilt.profit Tilt.tilt 1 0 2 false :=
  pass (d:=1) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0102 Tilt.data_ok
    Face0102.readyL Face0102.readyR
    EdenSeven.R01020.rightSeal EdenSeven.Reprice.Bill01020.checked

theorem done0102 : Size 1 0 2 ∧ Claims Tilt.profit Tilt.tilt 1 0 2 :=
  ⟨boxSize Raw.fitted0102, one_claim full01020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0102

namespace EdenSeven.R01030

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0103 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01030
#print axioms EdenSeven.R01030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01030 : Claim Tilt.profit Tilt.tilt 1 0 3 false :=
  pass (d:=1) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0103 Tilt.data_ok
    Face0103.readyL Face0103.readyR
    EdenSeven.R01030.rightSeal EdenSeven.Reprice.Bill01030.checked

theorem done0103 : Size 1 0 3 ∧ Claims Tilt.profit Tilt.tilt 1 0 3 :=
  ⟨boxSize Raw.fitted0103, one_claim full01030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0103

namespace EdenSeven.R01100

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0110 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01100
#print axioms EdenSeven.R01100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01100 : Claim Tilt.profit Tilt.tilt 1 1 0 false :=
  pass (d:=1) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0110 Tilt.data_ok
    Face0110.readyL Face0110.readyR
    EdenSeven.R01100.rightSeal EdenSeven.Reprice.Bill01100.checked

theorem done0110 : Size 1 1 0 ∧ Claims Tilt.profit Tilt.tilt 1 1 0 :=
  ⟨boxSize Raw.fitted0110, one_claim full01100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0110

namespace EdenSeven.R01110

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0111 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01110
#print axioms EdenSeven.R01110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01110 : Claim Tilt.profit Tilt.tilt 1 1 1 false :=
  pass (d:=1) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0111 Tilt.data_ok
    Face0111.readyL Face0111.readyR
    EdenSeven.R01110.rightSeal EdenSeven.Reprice.Bill01110.checked

theorem done0111 : Size 1 1 1 ∧ Claims Tilt.profit Tilt.tilt 1 1 1 :=
  ⟨boxSize Raw.fitted0111, one_claim full01110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0111

namespace EdenSeven.R01120

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0112 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01120
#print axioms EdenSeven.R01120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01120 : Claim Tilt.profit Tilt.tilt 1 1 2 false :=
  pass (d:=1) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0112 Tilt.data_ok
    Face0112.readyL Face0112.readyR
    EdenSeven.R01120.rightSeal EdenSeven.Reprice.Bill01120.checked

theorem done0112 : Size 1 1 2 ∧ Claims Tilt.profit Tilt.tilt 1 1 2 :=
  ⟨boxSize Raw.fitted0112, one_claim full01120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0112

namespace EdenSeven.R01130

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0113 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01130
#print axioms EdenSeven.R01130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01130 : Claim Tilt.profit Tilt.tilt 1 1 3 false :=
  pass (d:=1) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0113 Tilt.data_ok
    Face0113.readyL Face0113.readyR
    EdenSeven.R01130.rightSeal EdenSeven.Reprice.Bill01130.checked

theorem done0113 : Size 1 1 3 ∧ Claims Tilt.profit Tilt.tilt 1 1 3 :=
  ⟨boxSize Raw.fitted0113, one_claim full01130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0113

namespace EdenSeven.R01200

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0120 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01200
#print axioms EdenSeven.R01200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01200 : Claim Tilt.profit Tilt.tilt 1 2 0 false :=
  pass (d:=1) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0120 Tilt.data_ok
    Face0120.readyL Face0120.readyR
    EdenSeven.R01200.rightSeal EdenSeven.Reprice.Bill01200.checked

theorem done0120 : Size 1 2 0 ∧ Claims Tilt.profit Tilt.tilt 1 2 0 :=
  ⟨boxSize Raw.fitted0120, one_claim full01200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0120

namespace EdenSeven.R01210

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0121 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01210
#print axioms EdenSeven.R01210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01210 : Claim Tilt.profit Tilt.tilt 1 2 1 false :=
  pass (d:=1) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0121 Tilt.data_ok
    Face0121.readyL Face0121.readyR
    EdenSeven.R01210.rightSeal EdenSeven.Reprice.Bill01210.checked

theorem done0121 : Size 1 2 1 ∧ Claims Tilt.profit Tilt.tilt 1 2 1 :=
  ⟨boxSize Raw.fitted0121, one_claim full01210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0121

namespace EdenSeven.R01220

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0122 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01220
#print axioms EdenSeven.R01220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01220 : Claim Tilt.profit Tilt.tilt 1 2 2 false :=
  pass (d:=1) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0122 Tilt.data_ok
    Face0122.readyL Face0122.readyR
    EdenSeven.R01220.rightSeal EdenSeven.Reprice.Bill01220.checked

theorem done0122 : Size 1 2 2 ∧ Claims Tilt.profit Tilt.tilt 1 2 2 :=
  ⟨boxSize Raw.fitted0122, one_claim full01220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0122

namespace EdenSeven.R01230

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0123 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01230
#print axioms EdenSeven.R01230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01230 : Claim Tilt.profit Tilt.tilt 1 2 3 false :=
  pass (d:=1) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0123 Tilt.data_ok
    Face0123.readyL Face0123.readyR
    EdenSeven.R01230.rightSeal EdenSeven.Reprice.Bill01230.checked

theorem done0123 : Size 1 2 3 ∧ Claims Tilt.profit Tilt.tilt 1 2 3 :=
  ⟨boxSize Raw.fitted0123, one_claim full01230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0123

namespace EdenSeven.R01300

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0130 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01300
#print axioms EdenSeven.R01300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01300 : Claim Tilt.profit Tilt.tilt 1 3 0 false :=
  pass (d:=1) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0130 Tilt.data_ok
    Face0130.readyL Face0130.readyR
    EdenSeven.R01300.rightSeal EdenSeven.Reprice.Bill01300.checked

theorem done0130 : Size 1 3 0 ∧ Claims Tilt.profit Tilt.tilt 1 3 0 :=
  ⟨boxSize Raw.fitted0130, one_claim full01300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0130

namespace EdenSeven.R01310

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0131 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01310
#print axioms EdenSeven.R01310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01310 : Claim Tilt.profit Tilt.tilt 1 3 1 false :=
  pass (d:=1) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0131 Tilt.data_ok
    Face0131.readyL Face0131.readyR
    EdenSeven.R01310.rightSeal EdenSeven.Reprice.Bill01310.checked

theorem done0131 : Size 1 3 1 ∧ Claims Tilt.profit Tilt.tilt 1 3 1 :=
  ⟨boxSize Raw.fitted0131, one_claim full01310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0131

namespace EdenSeven.R01320

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0132 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01320
#print axioms EdenSeven.R01320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01320 : Claim Tilt.profit Tilt.tilt 1 3 2 false :=
  pass (d:=1) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0132 Tilt.data_ok
    Face0132.readyL Face0132.readyR
    EdenSeven.R01320.rightSeal EdenSeven.Reprice.Bill01320.checked

theorem done0132 : Size 1 3 2 ∧ Claims Tilt.profit Tilt.tilt 1 3 2 :=
  ⟨boxSize Raw.fitted0132, one_claim full01320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0132

namespace EdenSeven.R01330

theorem rightSeal : guard forest = true ∧ twin forest book 1 flagR 0 c0133 = true :=
  ⟨clean,region_full colsCount side0to280.valid⟩

end EdenSeven.R01330
#print axioms EdenSeven.R01330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full01330 : Claim Tilt.profit Tilt.tilt 1 3 3 false :=
  pass (d:=1) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0133 Tilt.data_ok
    Face0133.readyL Face0133.readyR
    EdenSeven.R01330.rightSeal EdenSeven.Reprice.Bill01330.checked

theorem done0133 : Size 1 3 3 ∧ Claims Tilt.profit Tilt.tilt 1 3 3 :=
  ⟨boxSize Raw.fitted0133, one_claim full01330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0133

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector01 (m n : ℕ) (h : Raw.central 1 m n) :
    Size 1 m n ∧ Claims Tilt.profit Tilt.tilt 1 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0100
  · exact done0101
  · exact done0102
  · exact done0103
  · exact done0110
  · exact done0111
  · exact done0112
  · exact done0113
  · exact done0120
  · exact done0121
  · exact done0122
  · exact done0123
  · exact done0130
  · exact done0131
  · exact done0132
  · exact done0133

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector01
