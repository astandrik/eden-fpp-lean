import Q7TriLink
import Q7TriSheet0300
import Q7RawFit0300
import Q7SStampA03000
import Q7TriSeal03000
import Q7TriSheet0301
import Q7RawFit0301
import Q7SStampA03010
import Q7TriSeal03010
import Q7TriSheet0302
import Q7RawFit0302
import Q7SStampA03020
import Q7TriSeal03020
import Q7TriSheet0303
import Q7RawFit0303
import Q7SStampA03030
import Q7TriSeal03030
import Q7TriSheet0310
import Q7RawFit0310
import Q7SStampA03100
import Q7TriSeal03100
import Q7TriSheet0311
import Q7RawFit0311
import Q7SStampA03110
import Q7TriSeal03110
import Q7TriSheet0312
import Q7RawFit0312
import Q7SStampA03120
import Q7TriSeal03120
import Q7TriSheet0313
import Q7RawFit0313
import Q7SStampA03130
import Q7TriSeal03130
import Q7TriSheet0320
import Q7RawFit0320
import Q7SStampA03200
import Q7TriSeal03200
import Q7TriSheet0321
import Q7RawFit0321
import Q7SStampA03210
import Q7TriSeal03210
import Q7TriSheet0322
import Q7RawFit0322
import Q7SStampA03220
import Q7TriSeal03220
import Q7TriSheet0323
import Q7RawFit0323
import Q7SStampA03230
import Q7TriSeal03230
import Q7TriSheet0330
import Q7RawFit0330
import Q7SStampA03300
import Q7TriSeal03300
import Q7TriSheet0331
import Q7RawFit0331
import Q7SStampA03310
import Q7TriSeal03310
import Q7TriSheet0332
import Q7RawFit0332
import Q7SStampA03320
import Q7TriSeal03320
import Q7TriSheet0333
import Q7RawFit0333
import Q7SStampA03330
import Q7TriSeal03330

namespace EdenSeven.R03000

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0300 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03000
#print axioms EdenSeven.R03000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03000 : Claim Tilt.profit Tilt.tilt 3 0 0 false :=
  pass (d:=3) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0300 Tilt.data_ok
    Face0300.readyL Face0300.readyR
    EdenSeven.R03000.rightSeal EdenSeven.Reprice.Bill03000.checked

theorem done0300 : Size 3 0 0 ∧ Claims Tilt.profit Tilt.tilt 3 0 0 :=
  ⟨boxSize Raw.fitted0300, one_claim full03000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0300

namespace EdenSeven.R03010

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0301 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03010
#print axioms EdenSeven.R03010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03010 : Claim Tilt.profit Tilt.tilt 3 0 1 false :=
  pass (d:=3) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0301 Tilt.data_ok
    Face0301.readyL Face0301.readyR
    EdenSeven.R03010.rightSeal EdenSeven.Reprice.Bill03010.checked

theorem done0301 : Size 3 0 1 ∧ Claims Tilt.profit Tilt.tilt 3 0 1 :=
  ⟨boxSize Raw.fitted0301, one_claim full03010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0301

namespace EdenSeven.R03020

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0302 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03020
#print axioms EdenSeven.R03020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03020 : Claim Tilt.profit Tilt.tilt 3 0 2 false :=
  pass (d:=3) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0302 Tilt.data_ok
    Face0302.readyL Face0302.readyR
    EdenSeven.R03020.rightSeal EdenSeven.Reprice.Bill03020.checked

theorem done0302 : Size 3 0 2 ∧ Claims Tilt.profit Tilt.tilt 3 0 2 :=
  ⟨boxSize Raw.fitted0302, one_claim full03020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0302

namespace EdenSeven.R03030

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0303 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03030
#print axioms EdenSeven.R03030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03030 : Claim Tilt.profit Tilt.tilt 3 0 3 false :=
  pass (d:=3) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0303 Tilt.data_ok
    Face0303.readyL Face0303.readyR
    EdenSeven.R03030.rightSeal EdenSeven.Reprice.Bill03030.checked

theorem done0303 : Size 3 0 3 ∧ Claims Tilt.profit Tilt.tilt 3 0 3 :=
  ⟨boxSize Raw.fitted0303, one_claim full03030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0303

namespace EdenSeven.R03100

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0310 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03100
#print axioms EdenSeven.R03100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03100 : Claim Tilt.profit Tilt.tilt 3 1 0 false :=
  pass (d:=3) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0310 Tilt.data_ok
    Face0310.readyL Face0310.readyR
    EdenSeven.R03100.rightSeal EdenSeven.Reprice.Bill03100.checked

theorem done0310 : Size 3 1 0 ∧ Claims Tilt.profit Tilt.tilt 3 1 0 :=
  ⟨boxSize Raw.fitted0310, one_claim full03100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0310

namespace EdenSeven.R03110

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0311 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03110
#print axioms EdenSeven.R03110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03110 : Claim Tilt.profit Tilt.tilt 3 1 1 false :=
  pass (d:=3) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0311 Tilt.data_ok
    Face0311.readyL Face0311.readyR
    EdenSeven.R03110.rightSeal EdenSeven.Reprice.Bill03110.checked

theorem done0311 : Size 3 1 1 ∧ Claims Tilt.profit Tilt.tilt 3 1 1 :=
  ⟨boxSize Raw.fitted0311, one_claim full03110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0311

namespace EdenSeven.R03120

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0312 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03120
#print axioms EdenSeven.R03120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03120 : Claim Tilt.profit Tilt.tilt 3 1 2 false :=
  pass (d:=3) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0312 Tilt.data_ok
    Face0312.readyL Face0312.readyR
    EdenSeven.R03120.rightSeal EdenSeven.Reprice.Bill03120.checked

theorem done0312 : Size 3 1 2 ∧ Claims Tilt.profit Tilt.tilt 3 1 2 :=
  ⟨boxSize Raw.fitted0312, one_claim full03120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0312

namespace EdenSeven.R03130

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0313 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03130
#print axioms EdenSeven.R03130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03130 : Claim Tilt.profit Tilt.tilt 3 1 3 false :=
  pass (d:=3) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0313 Tilt.data_ok
    Face0313.readyL Face0313.readyR
    EdenSeven.R03130.rightSeal EdenSeven.Reprice.Bill03130.checked

theorem done0313 : Size 3 1 3 ∧ Claims Tilt.profit Tilt.tilt 3 1 3 :=
  ⟨boxSize Raw.fitted0313, one_claim full03130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0313

namespace EdenSeven.R03200

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0320 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03200
#print axioms EdenSeven.R03200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03200 : Claim Tilt.profit Tilt.tilt 3 2 0 false :=
  pass (d:=3) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0320 Tilt.data_ok
    Face0320.readyL Face0320.readyR
    EdenSeven.R03200.rightSeal EdenSeven.Reprice.Bill03200.checked

theorem done0320 : Size 3 2 0 ∧ Claims Tilt.profit Tilt.tilt 3 2 0 :=
  ⟨boxSize Raw.fitted0320, one_claim full03200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0320

namespace EdenSeven.R03210

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0321 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03210
#print axioms EdenSeven.R03210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03210 : Claim Tilt.profit Tilt.tilt 3 2 1 false :=
  pass (d:=3) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0321 Tilt.data_ok
    Face0321.readyL Face0321.readyR
    EdenSeven.R03210.rightSeal EdenSeven.Reprice.Bill03210.checked

theorem done0321 : Size 3 2 1 ∧ Claims Tilt.profit Tilt.tilt 3 2 1 :=
  ⟨boxSize Raw.fitted0321, one_claim full03210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0321

namespace EdenSeven.R03220

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0322 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03220
#print axioms EdenSeven.R03220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03220 : Claim Tilt.profit Tilt.tilt 3 2 2 false :=
  pass (d:=3) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0322 Tilt.data_ok
    Face0322.readyL Face0322.readyR
    EdenSeven.R03220.rightSeal EdenSeven.Reprice.Bill03220.checked

theorem done0322 : Size 3 2 2 ∧ Claims Tilt.profit Tilt.tilt 3 2 2 :=
  ⟨boxSize Raw.fitted0322, one_claim full03220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0322

namespace EdenSeven.R03230

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0323 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03230
#print axioms EdenSeven.R03230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03230 : Claim Tilt.profit Tilt.tilt 3 2 3 false :=
  pass (d:=3) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0323 Tilt.data_ok
    Face0323.readyL Face0323.readyR
    EdenSeven.R03230.rightSeal EdenSeven.Reprice.Bill03230.checked

theorem done0323 : Size 3 2 3 ∧ Claims Tilt.profit Tilt.tilt 3 2 3 :=
  ⟨boxSize Raw.fitted0323, one_claim full03230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0323

namespace EdenSeven.R03300

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0330 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03300
#print axioms EdenSeven.R03300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03300 : Claim Tilt.profit Tilt.tilt 3 3 0 false :=
  pass (d:=3) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0330 Tilt.data_ok
    Face0330.readyL Face0330.readyR
    EdenSeven.R03300.rightSeal EdenSeven.Reprice.Bill03300.checked

theorem done0330 : Size 3 3 0 ∧ Claims Tilt.profit Tilt.tilt 3 3 0 :=
  ⟨boxSize Raw.fitted0330, one_claim full03300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0330

namespace EdenSeven.R03310

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0331 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03310
#print axioms EdenSeven.R03310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03310 : Claim Tilt.profit Tilt.tilt 3 3 1 false :=
  pass (d:=3) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0331 Tilt.data_ok
    Face0331.readyL Face0331.readyR
    EdenSeven.R03310.rightSeal EdenSeven.Reprice.Bill03310.checked

theorem done0331 : Size 3 3 1 ∧ Claims Tilt.profit Tilt.tilt 3 3 1 :=
  ⟨boxSize Raw.fitted0331, one_claim full03310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0331

namespace EdenSeven.R03320

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0332 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03320
#print axioms EdenSeven.R03320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03320 : Claim Tilt.profit Tilt.tilt 3 3 2 false :=
  pass (d:=3) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0332 Tilt.data_ok
    Face0332.readyL Face0332.readyR
    EdenSeven.R03320.rightSeal EdenSeven.Reprice.Bill03320.checked

theorem done0332 : Size 3 3 2 ∧ Claims Tilt.profit Tilt.tilt 3 3 2 :=
  ⟨boxSize Raw.fitted0332, one_claim full03320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0332

namespace EdenSeven.R03330

theorem rightSeal : guard forest = true ∧ twin forest book 3 flagR 0 c0333 = true :=
  ⟨clean,region_full colsCount side0to288.valid⟩

end EdenSeven.R03330
#print axioms EdenSeven.R03330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full03330 : Claim Tilt.profit Tilt.tilt 3 3 3 false :=
  pass (d:=3) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0333 Tilt.data_ok
    Face0333.readyL Face0333.readyR
    EdenSeven.R03330.rightSeal EdenSeven.Reprice.Bill03330.checked

theorem done0333 : Size 3 3 3 ∧ Claims Tilt.profit Tilt.tilt 3 3 3 :=
  ⟨boxSize Raw.fitted0333, one_claim full03330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0333

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector03 (m n : ℕ) (h : Raw.central 3 m n) :
    Size 3 m n ∧ Claims Tilt.profit Tilt.tilt 3 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0300
  · exact done0301
  · exact done0302
  · exact done0303
  · exact done0310
  · exact done0311
  · exact done0312
  · exact done0313
  · exact done0320
  · exact done0321
  · exact done0322
  · exact done0323
  · exact done0330
  · exact done0331
  · exact done0332
  · exact done0333

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector03
