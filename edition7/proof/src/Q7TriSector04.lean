import Q7TriLink
import Q7TriSheet0400
import Q7RawFit0400
import Q7SStampA04000
import Q7TriSeal04000
import Q7TriSheet0401
import Q7RawFit0401
import Q7SStampA04010
import Q7TriSeal04010
import Q7TriSheet0402
import Q7RawFit0402
import Q7SStampA04020
import Q7TriSeal04020
import Q7TriSheet0403
import Q7RawFit0403
import Q7SStampA04030
import Q7TriSeal04030
import Q7TriSheet0410
import Q7RawFit0410
import Q7SStampA04100
import Q7TriSeal04100
import Q7TriSheet0411
import Q7RawFit0411
import Q7SStampA04110
import Q7TriSeal04110
import Q7TriSheet0412
import Q7RawFit0412
import Q7SStampA04120
import Q7TriSeal04120
import Q7TriSheet0413
import Q7RawFit0413
import Q7SStampA04130
import Q7TriSeal04130
import Q7TriSheet0420
import Q7RawFit0420
import Q7SStampA04200
import Q7TriSeal04200
import Q7TriSheet0421
import Q7RawFit0421
import Q7SStampA04210
import Q7TriSeal04210
import Q7TriSheet0422
import Q7RawFit0422
import Q7SStampA04220
import Q7TriSeal04220
import Q7TriSheet0423
import Q7RawFit0423
import Q7SStampA04230
import Q7TriSeal04230
import Q7TriSheet0430
import Q7RawFit0430
import Q7SStampA04300
import Q7TriSeal04300
import Q7TriSheet0431
import Q7RawFit0431
import Q7SStampA04310
import Q7TriSeal04310
import Q7TriSheet0432
import Q7RawFit0432
import Q7SStampA04320
import Q7TriSeal04320
import Q7TriSheet0433
import Q7RawFit0433
import Q7SStampA04330
import Q7TriSeal04330

namespace EdenSeven.R04000

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0400 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04000
#print axioms EdenSeven.R04000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04000 : Claim Tilt.profit Tilt.tilt 4 0 0 false :=
  pass (d:=4) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0400 Tilt.data_ok
    Face0400.readyL Face0400.readyR
    EdenSeven.R04000.rightSeal EdenSeven.Reprice.Bill04000.checked

theorem done0400 : Size 4 0 0 ∧ Claims Tilt.profit Tilt.tilt 4 0 0 :=
  ⟨boxSize Raw.fitted0400, one_claim full04000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0400

namespace EdenSeven.R04010

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0401 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04010
#print axioms EdenSeven.R04010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04010 : Claim Tilt.profit Tilt.tilt 4 0 1 false :=
  pass (d:=4) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0401 Tilt.data_ok
    Face0401.readyL Face0401.readyR
    EdenSeven.R04010.rightSeal EdenSeven.Reprice.Bill04010.checked

theorem done0401 : Size 4 0 1 ∧ Claims Tilt.profit Tilt.tilt 4 0 1 :=
  ⟨boxSize Raw.fitted0401, one_claim full04010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0401

namespace EdenSeven.R04020

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0402 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04020
#print axioms EdenSeven.R04020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04020 : Claim Tilt.profit Tilt.tilt 4 0 2 false :=
  pass (d:=4) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0402 Tilt.data_ok
    Face0402.readyL Face0402.readyR
    EdenSeven.R04020.rightSeal EdenSeven.Reprice.Bill04020.checked

theorem done0402 : Size 4 0 2 ∧ Claims Tilt.profit Tilt.tilt 4 0 2 :=
  ⟨boxSize Raw.fitted0402, one_claim full04020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0402

namespace EdenSeven.R04030

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0403 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04030
#print axioms EdenSeven.R04030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04030 : Claim Tilt.profit Tilt.tilt 4 0 3 false :=
  pass (d:=4) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0403 Tilt.data_ok
    Face0403.readyL Face0403.readyR
    EdenSeven.R04030.rightSeal EdenSeven.Reprice.Bill04030.checked

theorem done0403 : Size 4 0 3 ∧ Claims Tilt.profit Tilt.tilt 4 0 3 :=
  ⟨boxSize Raw.fitted0403, one_claim full04030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0403

namespace EdenSeven.R04100

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0410 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04100
#print axioms EdenSeven.R04100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04100 : Claim Tilt.profit Tilt.tilt 4 1 0 false :=
  pass (d:=4) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0410 Tilt.data_ok
    Face0410.readyL Face0410.readyR
    EdenSeven.R04100.rightSeal EdenSeven.Reprice.Bill04100.checked

theorem done0410 : Size 4 1 0 ∧ Claims Tilt.profit Tilt.tilt 4 1 0 :=
  ⟨boxSize Raw.fitted0410, one_claim full04100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0410

namespace EdenSeven.R04110

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0411 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04110
#print axioms EdenSeven.R04110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04110 : Claim Tilt.profit Tilt.tilt 4 1 1 false :=
  pass (d:=4) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0411 Tilt.data_ok
    Face0411.readyL Face0411.readyR
    EdenSeven.R04110.rightSeal EdenSeven.Reprice.Bill04110.checked

theorem done0411 : Size 4 1 1 ∧ Claims Tilt.profit Tilt.tilt 4 1 1 :=
  ⟨boxSize Raw.fitted0411, one_claim full04110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0411

namespace EdenSeven.R04120

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0412 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04120
#print axioms EdenSeven.R04120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04120 : Claim Tilt.profit Tilt.tilt 4 1 2 false :=
  pass (d:=4) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0412 Tilt.data_ok
    Face0412.readyL Face0412.readyR
    EdenSeven.R04120.rightSeal EdenSeven.Reprice.Bill04120.checked

theorem done0412 : Size 4 1 2 ∧ Claims Tilt.profit Tilt.tilt 4 1 2 :=
  ⟨boxSize Raw.fitted0412, one_claim full04120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0412

namespace EdenSeven.R04130

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0413 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04130
#print axioms EdenSeven.R04130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04130 : Claim Tilt.profit Tilt.tilt 4 1 3 false :=
  pass (d:=4) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0413 Tilt.data_ok
    Face0413.readyL Face0413.readyR
    EdenSeven.R04130.rightSeal EdenSeven.Reprice.Bill04130.checked

theorem done0413 : Size 4 1 3 ∧ Claims Tilt.profit Tilt.tilt 4 1 3 :=
  ⟨boxSize Raw.fitted0413, one_claim full04130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0413

namespace EdenSeven.R04200

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0420 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04200
#print axioms EdenSeven.R04200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04200 : Claim Tilt.profit Tilt.tilt 4 2 0 false :=
  pass (d:=4) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0420 Tilt.data_ok
    Face0420.readyL Face0420.readyR
    EdenSeven.R04200.rightSeal EdenSeven.Reprice.Bill04200.checked

theorem done0420 : Size 4 2 0 ∧ Claims Tilt.profit Tilt.tilt 4 2 0 :=
  ⟨boxSize Raw.fitted0420, one_claim full04200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0420

namespace EdenSeven.R04210

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0421 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04210
#print axioms EdenSeven.R04210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04210 : Claim Tilt.profit Tilt.tilt 4 2 1 false :=
  pass (d:=4) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0421 Tilt.data_ok
    Face0421.readyL Face0421.readyR
    EdenSeven.R04210.rightSeal EdenSeven.Reprice.Bill04210.checked

theorem done0421 : Size 4 2 1 ∧ Claims Tilt.profit Tilt.tilt 4 2 1 :=
  ⟨boxSize Raw.fitted0421, one_claim full04210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0421

namespace EdenSeven.R04220

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0422 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04220
#print axioms EdenSeven.R04220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04220 : Claim Tilt.profit Tilt.tilt 4 2 2 false :=
  pass (d:=4) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0422 Tilt.data_ok
    Face0422.readyL Face0422.readyR
    EdenSeven.R04220.rightSeal EdenSeven.Reprice.Bill04220.checked

theorem done0422 : Size 4 2 2 ∧ Claims Tilt.profit Tilt.tilt 4 2 2 :=
  ⟨boxSize Raw.fitted0422, one_claim full04220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0422

namespace EdenSeven.R04230

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0423 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04230
#print axioms EdenSeven.R04230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04230 : Claim Tilt.profit Tilt.tilt 4 2 3 false :=
  pass (d:=4) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0423 Tilt.data_ok
    Face0423.readyL Face0423.readyR
    EdenSeven.R04230.rightSeal EdenSeven.Reprice.Bill04230.checked

theorem done0423 : Size 4 2 3 ∧ Claims Tilt.profit Tilt.tilt 4 2 3 :=
  ⟨boxSize Raw.fitted0423, one_claim full04230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0423

namespace EdenSeven.R04300

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0430 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04300
#print axioms EdenSeven.R04300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04300 : Claim Tilt.profit Tilt.tilt 4 3 0 false :=
  pass (d:=4) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0430 Tilt.data_ok
    Face0430.readyL Face0430.readyR
    EdenSeven.R04300.rightSeal EdenSeven.Reprice.Bill04300.checked

theorem done0430 : Size 4 3 0 ∧ Claims Tilt.profit Tilt.tilt 4 3 0 :=
  ⟨boxSize Raw.fitted0430, one_claim full04300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0430

namespace EdenSeven.R04310

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0431 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04310
#print axioms EdenSeven.R04310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04310 : Claim Tilt.profit Tilt.tilt 4 3 1 false :=
  pass (d:=4) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0431 Tilt.data_ok
    Face0431.readyL Face0431.readyR
    EdenSeven.R04310.rightSeal EdenSeven.Reprice.Bill04310.checked

theorem done0431 : Size 4 3 1 ∧ Claims Tilt.profit Tilt.tilt 4 3 1 :=
  ⟨boxSize Raw.fitted0431, one_claim full04310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0431

namespace EdenSeven.R04320

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0432 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04320
#print axioms EdenSeven.R04320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04320 : Claim Tilt.profit Tilt.tilt 4 3 2 false :=
  pass (d:=4) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0432 Tilt.data_ok
    Face0432.readyL Face0432.readyR
    EdenSeven.R04320.rightSeal EdenSeven.Reprice.Bill04320.checked

theorem done0432 : Size 4 3 2 ∧ Claims Tilt.profit Tilt.tilt 4 3 2 :=
  ⟨boxSize Raw.fitted0432, one_claim full04320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0432

namespace EdenSeven.R04330

theorem rightSeal : guard forest = true ∧ twin forest book 4 flagR 0 c0433 = true :=
  ⟨clean,region_full colsCount side0to292.valid⟩

end EdenSeven.R04330
#print axioms EdenSeven.R04330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full04330 : Claim Tilt.profit Tilt.tilt 4 3 3 false :=
  pass (d:=4) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0433 Tilt.data_ok
    Face0433.readyL Face0433.readyR
    EdenSeven.R04330.rightSeal EdenSeven.Reprice.Bill04330.checked

theorem done0433 : Size 4 3 3 ∧ Claims Tilt.profit Tilt.tilt 4 3 3 :=
  ⟨boxSize Raw.fitted0433, one_claim full04330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0433

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector04 (m n : ℕ) (h : Raw.central 4 m n) :
    Size 4 m n ∧ Claims Tilt.profit Tilt.tilt 4 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0400
  · exact done0401
  · exact done0402
  · exact done0403
  · exact done0410
  · exact done0411
  · exact done0412
  · exact done0413
  · exact done0420
  · exact done0421
  · exact done0422
  · exact done0423
  · exact done0430
  · exact done0431
  · exact done0432
  · exact done0433

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector04
