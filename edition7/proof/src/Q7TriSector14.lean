import Q7TriLink
import Q7TriSheet1400
import Q7RawFit1400
import Q7SStampA14000
import Q7TriSeal14000
import Q7TriSheet1401
import Q7RawFit1401
import Q7SStampA14010
import Q7TriSeal14010
import Q7TriSheet1402
import Q7RawFit1402
import Q7SStampA14020
import Q7TriSeal14020
import Q7TriSheet1403
import Q7RawFit1403
import Q7SStampA14030
import Q7TriSeal14030
import Q7TriSheet1410
import Q7RawFit1410
import Q7SStampA14100
import Q7TriSeal14100
import Q7TriSheet1411
import Q7RawFit1411
import Q7SStampA14110
import Q7TriSeal14110
import Q7TriSheet1412
import Q7RawFit1412
import Q7SStampA14120
import Q7TriSeal14120
import Q7TriSheet1413
import Q7RawFit1413
import Q7SStampA14130
import Q7TriSeal14130
import Q7TriSheet1420
import Q7RawFit1420
import Q7SStampA14200
import Q7TriSeal14200
import Q7TriSheet1421
import Q7RawFit1421
import Q7SStampA14210
import Q7TriSeal14210
import Q7TriSheet1422
import Q7RawFit1422
import Q7SStampA14220
import Q7TriSeal14220
import Q7TriSheet1423
import Q7RawFit1423
import Q7SStampA14230
import Q7TriSeal14230
import Q7TriSheet1430
import Q7RawFit1430
import Q7SStampA14300
import Q7TriSeal14300
import Q7TriSheet1431
import Q7RawFit1431
import Q7SStampA14310
import Q7TriSeal14310
import Q7TriSheet1432
import Q7RawFit1432
import Q7SStampA14320
import Q7TriSeal14320
import Q7TriSheet1433
import Q7RawFit1433
import Q7SStampA14330
import Q7TriSeal14330

namespace EdenSeven.R14000

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1400 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14000
#print axioms EdenSeven.R14000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14000 : Claim Tilt.profit Tilt.tilt 14 0 0 false :=
  pass (d:=14) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1400 Tilt.data_ok
    Face1400.readyL Face1400.readyR
    EdenSeven.R14000.rightSeal EdenSeven.Reprice.Bill14000.checked

theorem done1400 : Size 14 0 0 ∧ Claims Tilt.profit Tilt.tilt 14 0 0 :=
  ⟨boxSize Raw.fitted1400, one_claim full14000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1400

namespace EdenSeven.R14010

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1401 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14010
#print axioms EdenSeven.R14010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14010 : Claim Tilt.profit Tilt.tilt 14 0 1 false :=
  pass (d:=14) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1401 Tilt.data_ok
    Face1401.readyL Face1401.readyR
    EdenSeven.R14010.rightSeal EdenSeven.Reprice.Bill14010.checked

theorem done1401 : Size 14 0 1 ∧ Claims Tilt.profit Tilt.tilt 14 0 1 :=
  ⟨boxSize Raw.fitted1401, one_claim full14010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1401

namespace EdenSeven.R14020

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1402 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14020
#print axioms EdenSeven.R14020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14020 : Claim Tilt.profit Tilt.tilt 14 0 2 false :=
  pass (d:=14) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1402 Tilt.data_ok
    Face1402.readyL Face1402.readyR
    EdenSeven.R14020.rightSeal EdenSeven.Reprice.Bill14020.checked

theorem done1402 : Size 14 0 2 ∧ Claims Tilt.profit Tilt.tilt 14 0 2 :=
  ⟨boxSize Raw.fitted1402, one_claim full14020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1402

namespace EdenSeven.R14030

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1403 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14030
#print axioms EdenSeven.R14030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14030 : Claim Tilt.profit Tilt.tilt 14 0 3 false :=
  pass (d:=14) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1403 Tilt.data_ok
    Face1403.readyL Face1403.readyR
    EdenSeven.R14030.rightSeal EdenSeven.Reprice.Bill14030.checked

theorem done1403 : Size 14 0 3 ∧ Claims Tilt.profit Tilt.tilt 14 0 3 :=
  ⟨boxSize Raw.fitted1403, one_claim full14030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1403

namespace EdenSeven.R14100

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1410 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14100
#print axioms EdenSeven.R14100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14100 : Claim Tilt.profit Tilt.tilt 14 1 0 false :=
  pass (d:=14) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1410 Tilt.data_ok
    Face1410.readyL Face1410.readyR
    EdenSeven.R14100.rightSeal EdenSeven.Reprice.Bill14100.checked

theorem done1410 : Size 14 1 0 ∧ Claims Tilt.profit Tilt.tilt 14 1 0 :=
  ⟨boxSize Raw.fitted1410, one_claim full14100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1410

namespace EdenSeven.R14110

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1411 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14110
#print axioms EdenSeven.R14110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14110 : Claim Tilt.profit Tilt.tilt 14 1 1 false :=
  pass (d:=14) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1411 Tilt.data_ok
    Face1411.readyL Face1411.readyR
    EdenSeven.R14110.rightSeal EdenSeven.Reprice.Bill14110.checked

theorem done1411 : Size 14 1 1 ∧ Claims Tilt.profit Tilt.tilt 14 1 1 :=
  ⟨boxSize Raw.fitted1411, one_claim full14110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1411

namespace EdenSeven.R14120

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1412 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14120
#print axioms EdenSeven.R14120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14120 : Claim Tilt.profit Tilt.tilt 14 1 2 false :=
  pass (d:=14) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1412 Tilt.data_ok
    Face1412.readyL Face1412.readyR
    EdenSeven.R14120.rightSeal EdenSeven.Reprice.Bill14120.checked

theorem done1412 : Size 14 1 2 ∧ Claims Tilt.profit Tilt.tilt 14 1 2 :=
  ⟨boxSize Raw.fitted1412, one_claim full14120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1412

namespace EdenSeven.R14130

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1413 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14130
#print axioms EdenSeven.R14130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14130 : Claim Tilt.profit Tilt.tilt 14 1 3 false :=
  pass (d:=14) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1413 Tilt.data_ok
    Face1413.readyL Face1413.readyR
    EdenSeven.R14130.rightSeal EdenSeven.Reprice.Bill14130.checked

theorem done1413 : Size 14 1 3 ∧ Claims Tilt.profit Tilt.tilt 14 1 3 :=
  ⟨boxSize Raw.fitted1413, one_claim full14130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1413

namespace EdenSeven.R14200

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1420 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14200
#print axioms EdenSeven.R14200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14200 : Claim Tilt.profit Tilt.tilt 14 2 0 false :=
  pass (d:=14) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1420 Tilt.data_ok
    Face1420.readyL Face1420.readyR
    EdenSeven.R14200.rightSeal EdenSeven.Reprice.Bill14200.checked

theorem done1420 : Size 14 2 0 ∧ Claims Tilt.profit Tilt.tilt 14 2 0 :=
  ⟨boxSize Raw.fitted1420, one_claim full14200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1420

namespace EdenSeven.R14210

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1421 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14210
#print axioms EdenSeven.R14210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14210 : Claim Tilt.profit Tilt.tilt 14 2 1 false :=
  pass (d:=14) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1421 Tilt.data_ok
    Face1421.readyL Face1421.readyR
    EdenSeven.R14210.rightSeal EdenSeven.Reprice.Bill14210.checked

theorem done1421 : Size 14 2 1 ∧ Claims Tilt.profit Tilt.tilt 14 2 1 :=
  ⟨boxSize Raw.fitted1421, one_claim full14210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1421

namespace EdenSeven.R14220

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1422 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14220
#print axioms EdenSeven.R14220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14220 : Claim Tilt.profit Tilt.tilt 14 2 2 false :=
  pass (d:=14) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1422 Tilt.data_ok
    Face1422.readyL Face1422.readyR
    EdenSeven.R14220.rightSeal EdenSeven.Reprice.Bill14220.checked

theorem done1422 : Size 14 2 2 ∧ Claims Tilt.profit Tilt.tilt 14 2 2 :=
  ⟨boxSize Raw.fitted1422, one_claim full14220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1422

namespace EdenSeven.R14230

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1423 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14230
#print axioms EdenSeven.R14230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14230 : Claim Tilt.profit Tilt.tilt 14 2 3 false :=
  pass (d:=14) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1423 Tilt.data_ok
    Face1423.readyL Face1423.readyR
    EdenSeven.R14230.rightSeal EdenSeven.Reprice.Bill14230.checked

theorem done1423 : Size 14 2 3 ∧ Claims Tilt.profit Tilt.tilt 14 2 3 :=
  ⟨boxSize Raw.fitted1423, one_claim full14230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1423

namespace EdenSeven.R14300

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1430 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14300
#print axioms EdenSeven.R14300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14300 : Claim Tilt.profit Tilt.tilt 14 3 0 false :=
  pass (d:=14) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1430 Tilt.data_ok
    Face1430.readyL Face1430.readyR
    EdenSeven.R14300.rightSeal EdenSeven.Reprice.Bill14300.checked

theorem done1430 : Size 14 3 0 ∧ Claims Tilt.profit Tilt.tilt 14 3 0 :=
  ⟨boxSize Raw.fitted1430, one_claim full14300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1430

namespace EdenSeven.R14310

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1431 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14310
#print axioms EdenSeven.R14310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14310 : Claim Tilt.profit Tilt.tilt 14 3 1 false :=
  pass (d:=14) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1431 Tilt.data_ok
    Face1431.readyL Face1431.readyR
    EdenSeven.R14310.rightSeal EdenSeven.Reprice.Bill14310.checked

theorem done1431 : Size 14 3 1 ∧ Claims Tilt.profit Tilt.tilt 14 3 1 :=
  ⟨boxSize Raw.fitted1431, one_claim full14310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1431

namespace EdenSeven.R14320

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1432 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14320
#print axioms EdenSeven.R14320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14320 : Claim Tilt.profit Tilt.tilt 14 3 2 false :=
  pass (d:=14) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1432 Tilt.data_ok
    Face1432.readyL Face1432.readyR
    EdenSeven.R14320.rightSeal EdenSeven.Reprice.Bill14320.checked

theorem done1432 : Size 14 3 2 ∧ Claims Tilt.profit Tilt.tilt 14 3 2 :=
  ⟨boxSize Raw.fitted1432, one_claim full14320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1432

namespace EdenSeven.R14330

theorem rightSeal : guard forest = true ∧ twin forest book 14 flagR 0 c1433 = true :=
  ⟨clean,region_full colsCount side0to332.valid⟩

end EdenSeven.R14330
#print axioms EdenSeven.R14330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full14330 : Claim Tilt.profit Tilt.tilt 14 3 3 false :=
  pass (d:=14) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1433 Tilt.data_ok
    Face1433.readyL Face1433.readyR
    EdenSeven.R14330.rightSeal EdenSeven.Reprice.Bill14330.checked

theorem done1433 : Size 14 3 3 ∧ Claims Tilt.profit Tilt.tilt 14 3 3 :=
  ⟨boxSize Raw.fitted1433, one_claim full14330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1433

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector14 (m n : ℕ) (h : Raw.central 14 m n) :
    Size 14 m n ∧ Claims Tilt.profit Tilt.tilt 14 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1400
  · exact done1401
  · exact done1402
  · exact done1403
  · exact done1410
  · exact done1411
  · exact done1412
  · exact done1413
  · exact done1420
  · exact done1421
  · exact done1422
  · exact done1423
  · exact done1430
  · exact done1431
  · exact done1432
  · exact done1433

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector14
