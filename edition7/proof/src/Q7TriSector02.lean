import Q7TriLink
import Q7TriSheet0200
import Q7RawFit0200
import Q7SStampA02000
import Q7TriSeal02000
import Q7TriSheet0201
import Q7RawFit0201
import Q7SStampA02010
import Q7TriSeal02010
import Q7TriSheet0202
import Q7RawFit0202
import Q7SStampA02020
import Q7TriSeal02020
import Q7TriSheet0203
import Q7RawFit0203
import Q7SStampA02030
import Q7TriSeal02030
import Q7TriSheet0210
import Q7RawFit0210
import Q7SStampA02100
import Q7TriSeal02100
import Q7TriSheet0211
import Q7RawFit0211
import Q7SStampA02110
import Q7TriSeal02110
import Q7TriSheet0212
import Q7RawFit0212
import Q7SStampA02120
import Q7TriSeal02120
import Q7TriSheet0213
import Q7RawFit0213
import Q7SStampA02130
import Q7TriSeal02130
import Q7TriSheet0220
import Q7RawFit0220
import Q7SStampA02200
import Q7TriSeal02200
import Q7TriSheet0221
import Q7RawFit0221
import Q7SStampA02210
import Q7TriSeal02210
import Q7TriSheet0222
import Q7RawFit0222
import Q7SStampA02220
import Q7TriSeal02220
import Q7TriSheet0223
import Q7RawFit0223
import Q7SStampA02230
import Q7TriSeal02230
import Q7TriSheet0230
import Q7RawFit0230
import Q7SStampA02300
import Q7TriSeal02300
import Q7TriSheet0231
import Q7RawFit0231
import Q7SStampA02310
import Q7TriSeal02310
import Q7TriSheet0232
import Q7RawFit0232
import Q7SStampA02320
import Q7TriSeal02320
import Q7TriSheet0233
import Q7RawFit0233
import Q7SStampA02330
import Q7TriSeal02330

namespace EdenSeven.R02000

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0200 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02000
#print axioms EdenSeven.R02000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02000 : Claim Tilt.profit Tilt.tilt 2 0 0 false :=
  pass (d:=2) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0200 Tilt.data_ok
    Face0200.readyL Face0200.readyR
    EdenSeven.R02000.rightSeal EdenSeven.Reprice.Bill02000.checked

theorem done0200 : Size 2 0 0 ∧ Claims Tilt.profit Tilt.tilt 2 0 0 :=
  ⟨boxSize Raw.fitted0200, one_claim full02000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0200

namespace EdenSeven.R02010

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0201 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02010
#print axioms EdenSeven.R02010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02010 : Claim Tilt.profit Tilt.tilt 2 0 1 false :=
  pass (d:=2) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0201 Tilt.data_ok
    Face0201.readyL Face0201.readyR
    EdenSeven.R02010.rightSeal EdenSeven.Reprice.Bill02010.checked

theorem done0201 : Size 2 0 1 ∧ Claims Tilt.profit Tilt.tilt 2 0 1 :=
  ⟨boxSize Raw.fitted0201, one_claim full02010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0201

namespace EdenSeven.R02020

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0202 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02020
#print axioms EdenSeven.R02020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02020 : Claim Tilt.profit Tilt.tilt 2 0 2 false :=
  pass (d:=2) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0202 Tilt.data_ok
    Face0202.readyL Face0202.readyR
    EdenSeven.R02020.rightSeal EdenSeven.Reprice.Bill02020.checked

theorem done0202 : Size 2 0 2 ∧ Claims Tilt.profit Tilt.tilt 2 0 2 :=
  ⟨boxSize Raw.fitted0202, one_claim full02020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0202

namespace EdenSeven.R02030

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0203 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02030
#print axioms EdenSeven.R02030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02030 : Claim Tilt.profit Tilt.tilt 2 0 3 false :=
  pass (d:=2) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0203 Tilt.data_ok
    Face0203.readyL Face0203.readyR
    EdenSeven.R02030.rightSeal EdenSeven.Reprice.Bill02030.checked

theorem done0203 : Size 2 0 3 ∧ Claims Tilt.profit Tilt.tilt 2 0 3 :=
  ⟨boxSize Raw.fitted0203, one_claim full02030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0203

namespace EdenSeven.R02100

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0210 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02100
#print axioms EdenSeven.R02100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02100 : Claim Tilt.profit Tilt.tilt 2 1 0 false :=
  pass (d:=2) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0210 Tilt.data_ok
    Face0210.readyL Face0210.readyR
    EdenSeven.R02100.rightSeal EdenSeven.Reprice.Bill02100.checked

theorem done0210 : Size 2 1 0 ∧ Claims Tilt.profit Tilt.tilt 2 1 0 :=
  ⟨boxSize Raw.fitted0210, one_claim full02100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0210

namespace EdenSeven.R02110

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0211 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02110
#print axioms EdenSeven.R02110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02110 : Claim Tilt.profit Tilt.tilt 2 1 1 false :=
  pass (d:=2) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0211 Tilt.data_ok
    Face0211.readyL Face0211.readyR
    EdenSeven.R02110.rightSeal EdenSeven.Reprice.Bill02110.checked

theorem done0211 : Size 2 1 1 ∧ Claims Tilt.profit Tilt.tilt 2 1 1 :=
  ⟨boxSize Raw.fitted0211, one_claim full02110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0211

namespace EdenSeven.R02120

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0212 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02120
#print axioms EdenSeven.R02120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02120 : Claim Tilt.profit Tilt.tilt 2 1 2 false :=
  pass (d:=2) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0212 Tilt.data_ok
    Face0212.readyL Face0212.readyR
    EdenSeven.R02120.rightSeal EdenSeven.Reprice.Bill02120.checked

theorem done0212 : Size 2 1 2 ∧ Claims Tilt.profit Tilt.tilt 2 1 2 :=
  ⟨boxSize Raw.fitted0212, one_claim full02120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0212

namespace EdenSeven.R02130

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0213 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02130
#print axioms EdenSeven.R02130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02130 : Claim Tilt.profit Tilt.tilt 2 1 3 false :=
  pass (d:=2) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0213 Tilt.data_ok
    Face0213.readyL Face0213.readyR
    EdenSeven.R02130.rightSeal EdenSeven.Reprice.Bill02130.checked

theorem done0213 : Size 2 1 3 ∧ Claims Tilt.profit Tilt.tilt 2 1 3 :=
  ⟨boxSize Raw.fitted0213, one_claim full02130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0213

namespace EdenSeven.R02200

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0220 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02200
#print axioms EdenSeven.R02200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02200 : Claim Tilt.profit Tilt.tilt 2 2 0 false :=
  pass (d:=2) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0220 Tilt.data_ok
    Face0220.readyL Face0220.readyR
    EdenSeven.R02200.rightSeal EdenSeven.Reprice.Bill02200.checked

theorem done0220 : Size 2 2 0 ∧ Claims Tilt.profit Tilt.tilt 2 2 0 :=
  ⟨boxSize Raw.fitted0220, one_claim full02200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0220

namespace EdenSeven.R02210

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0221 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02210
#print axioms EdenSeven.R02210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02210 : Claim Tilt.profit Tilt.tilt 2 2 1 false :=
  pass (d:=2) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0221 Tilt.data_ok
    Face0221.readyL Face0221.readyR
    EdenSeven.R02210.rightSeal EdenSeven.Reprice.Bill02210.checked

theorem done0221 : Size 2 2 1 ∧ Claims Tilt.profit Tilt.tilt 2 2 1 :=
  ⟨boxSize Raw.fitted0221, one_claim full02210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0221

namespace EdenSeven.R02220

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0222 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02220
#print axioms EdenSeven.R02220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02220 : Claim Tilt.profit Tilt.tilt 2 2 2 false :=
  pass (d:=2) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0222 Tilt.data_ok
    Face0222.readyL Face0222.readyR
    EdenSeven.R02220.rightSeal EdenSeven.Reprice.Bill02220.checked

theorem done0222 : Size 2 2 2 ∧ Claims Tilt.profit Tilt.tilt 2 2 2 :=
  ⟨boxSize Raw.fitted0222, one_claim full02220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0222

namespace EdenSeven.R02230

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0223 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02230
#print axioms EdenSeven.R02230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02230 : Claim Tilt.profit Tilt.tilt 2 2 3 false :=
  pass (d:=2) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0223 Tilt.data_ok
    Face0223.readyL Face0223.readyR
    EdenSeven.R02230.rightSeal EdenSeven.Reprice.Bill02230.checked

theorem done0223 : Size 2 2 3 ∧ Claims Tilt.profit Tilt.tilt 2 2 3 :=
  ⟨boxSize Raw.fitted0223, one_claim full02230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0223

namespace EdenSeven.R02300

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0230 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02300
#print axioms EdenSeven.R02300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02300 : Claim Tilt.profit Tilt.tilt 2 3 0 false :=
  pass (d:=2) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted0230 Tilt.data_ok
    Face0230.readyL Face0230.readyR
    EdenSeven.R02300.rightSeal EdenSeven.Reprice.Bill02300.checked

theorem done0230 : Size 2 3 0 ∧ Claims Tilt.profit Tilt.tilt 2 3 0 :=
  ⟨boxSize Raw.fitted0230, one_claim full02300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0230

namespace EdenSeven.R02310

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0231 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02310
#print axioms EdenSeven.R02310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02310 : Claim Tilt.profit Tilt.tilt 2 3 1 false :=
  pass (d:=2) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0231 Tilt.data_ok
    Face0231.readyL Face0231.readyR
    EdenSeven.R02310.rightSeal EdenSeven.Reprice.Bill02310.checked

theorem done0231 : Size 2 3 1 ∧ Claims Tilt.profit Tilt.tilt 2 3 1 :=
  ⟨boxSize Raw.fitted0231, one_claim full02310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0231

namespace EdenSeven.R02320

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0232 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02320
#print axioms EdenSeven.R02320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02320 : Claim Tilt.profit Tilt.tilt 2 3 2 false :=
  pass (d:=2) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0232 Tilt.data_ok
    Face0232.readyL Face0232.readyR
    EdenSeven.R02320.rightSeal EdenSeven.Reprice.Bill02320.checked

theorem done0232 : Size 2 3 2 ∧ Claims Tilt.profit Tilt.tilt 2 3 2 :=
  ⟨boxSize Raw.fitted0232, one_claim full02320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0232

namespace EdenSeven.R02330

theorem rightSeal : guard forest = true ∧ twin forest book 2 flagR 0 c0233 = true :=
  ⟨clean,region_full colsCount side0to284.valid⟩

end EdenSeven.R02330
#print axioms EdenSeven.R02330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full02330 : Claim Tilt.profit Tilt.tilt 2 3 3 false :=
  pass (d:=2) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0233 Tilt.data_ok
    Face0233.readyL Face0233.readyR
    EdenSeven.R02330.rightSeal EdenSeven.Reprice.Bill02330.checked

theorem done0233 : Size 2 3 3 ∧ Claims Tilt.profit Tilt.tilt 2 3 3 :=
  ⟨boxSize Raw.fitted0233, one_claim full02330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0233

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector02 (m n : ℕ) (h : Raw.central 2 m n) :
    Size 2 m n ∧ Claims Tilt.profit Tilt.tilt 2 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0200
  · exact done0201
  · exact done0202
  · exact done0203
  · exact done0210
  · exact done0211
  · exact done0212
  · exact done0213
  · exact done0220
  · exact done0221
  · exact done0222
  · exact done0223
  · exact done0230
  · exact done0231
  · exact done0232
  · exact done0233

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector02
