import Q7TriLink
import Q7TriSheet1200
import Q7RawFit1200
import Q7SStampA12000
import Q7TriSeal12000
import Q7TriSheet1201
import Q7RawFit1201
import Q7SStampA12010
import Q7TriSeal12010
import Q7TriSheet1202
import Q7RawFit1202
import Q7SStampA12020
import Q7TriSeal12020
import Q7TriSheet1203
import Q7RawFit1203
import Q7SStampA12030
import Q7TriSeal12030
import Q7TriSheet1210
import Q7RawFit1210
import Q7SStampA12100
import Q7TriSeal12100
import Q7TriSheet1211
import Q7RawFit1211
import Q7SStampA12110
import Q7TriSeal12110
import Q7TriSheet1212
import Q7RawFit1212
import Q7SStampA12120
import Q7TriSeal12120
import Q7TriSheet1213
import Q7RawFit1213
import Q7SStampA12130
import Q7TriSeal12130
import Q7TriSheet1220
import Q7RawFit1220
import Q7SStampA12200
import Q7TriSeal12200
import Q7TriSheet1221
import Q7RawFit1221
import Q7SStampA12210
import Q7TriSeal12210
import Q7TriSheet1222
import Q7RawFit1222
import Q7SStampA12220
import Q7TriSeal12220
import Q7TriSheet1223
import Q7RawFit1223
import Q7SStampA12230
import Q7TriSeal12230
import Q7TriSheet1230
import Q7RawFit1230
import Q7SStampA12300
import Q7TriSeal12300
import Q7TriSheet1231
import Q7RawFit1231
import Q7SStampA12310
import Q7TriSeal12310
import Q7TriSheet1232
import Q7RawFit1232
import Q7SStampA12320
import Q7TriSeal12320
import Q7TriSheet1233
import Q7RawFit1233
import Q7SStampA12330
import Q7TriSeal12330

namespace EdenSeven.R12000

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1200 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12000
#print axioms EdenSeven.R12000.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12000 : Claim Tilt.profit Tilt.tilt 12 0 0 false :=
  pass (d:=12) (m:=0) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1200 Tilt.data_ok
    Face1200.readyL Face1200.readyR
    EdenSeven.R12000.rightSeal EdenSeven.Reprice.Bill12000.checked

theorem done1200 : Size 12 0 0 ∧ Claims Tilt.profit Tilt.tilt 12 0 0 :=
  ⟨boxSize Raw.fitted1200, one_claim full12000 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1200

namespace EdenSeven.R12010

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1201 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12010
#print axioms EdenSeven.R12010.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12010 : Claim Tilt.profit Tilt.tilt 12 0 1 false :=
  pass (d:=12) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1201 Tilt.data_ok
    Face1201.readyL Face1201.readyR
    EdenSeven.R12010.rightSeal EdenSeven.Reprice.Bill12010.checked

theorem done1201 : Size 12 0 1 ∧ Claims Tilt.profit Tilt.tilt 12 0 1 :=
  ⟨boxSize Raw.fitted1201, one_claim full12010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1201

namespace EdenSeven.R12020

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1202 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12020
#print axioms EdenSeven.R12020.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12020 : Claim Tilt.profit Tilt.tilt 12 0 2 false :=
  pass (d:=12) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1202 Tilt.data_ok
    Face1202.readyL Face1202.readyR
    EdenSeven.R12020.rightSeal EdenSeven.Reprice.Bill12020.checked

theorem done1202 : Size 12 0 2 ∧ Claims Tilt.profit Tilt.tilt 12 0 2 :=
  ⟨boxSize Raw.fitted1202, one_claim full12020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1202

namespace EdenSeven.R12030

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1203 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12030
#print axioms EdenSeven.R12030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12030 : Claim Tilt.profit Tilt.tilt 12 0 3 false :=
  pass (d:=12) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1203 Tilt.data_ok
    Face1203.readyL Face1203.readyR
    EdenSeven.R12030.rightSeal EdenSeven.Reprice.Bill12030.checked

theorem done1203 : Size 12 0 3 ∧ Claims Tilt.profit Tilt.tilt 12 0 3 :=
  ⟨boxSize Raw.fitted1203, one_claim full12030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1203

namespace EdenSeven.R12100

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1210 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12100
#print axioms EdenSeven.R12100.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12100 : Claim Tilt.profit Tilt.tilt 12 1 0 false :=
  pass (d:=12) (m:=1) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1210 Tilt.data_ok
    Face1210.readyL Face1210.readyR
    EdenSeven.R12100.rightSeal EdenSeven.Reprice.Bill12100.checked

theorem done1210 : Size 12 1 0 ∧ Claims Tilt.profit Tilt.tilt 12 1 0 :=
  ⟨boxSize Raw.fitted1210, one_claim full12100 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1210

namespace EdenSeven.R12110

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1211 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12110
#print axioms EdenSeven.R12110.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12110 : Claim Tilt.profit Tilt.tilt 12 1 1 false :=
  pass (d:=12) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1211 Tilt.data_ok
    Face1211.readyL Face1211.readyR
    EdenSeven.R12110.rightSeal EdenSeven.Reprice.Bill12110.checked

theorem done1211 : Size 12 1 1 ∧ Claims Tilt.profit Tilt.tilt 12 1 1 :=
  ⟨boxSize Raw.fitted1211, one_claim full12110 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1211

namespace EdenSeven.R12120

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1212 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12120
#print axioms EdenSeven.R12120.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12120 : Claim Tilt.profit Tilt.tilt 12 1 2 false :=
  pass (d:=12) (m:=1) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1212 Tilt.data_ok
    Face1212.readyL Face1212.readyR
    EdenSeven.R12120.rightSeal EdenSeven.Reprice.Bill12120.checked

theorem done1212 : Size 12 1 2 ∧ Claims Tilt.profit Tilt.tilt 12 1 2 :=
  ⟨boxSize Raw.fitted1212, one_claim full12120 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1212

namespace EdenSeven.R12130

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1213 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12130
#print axioms EdenSeven.R12130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12130 : Claim Tilt.profit Tilt.tilt 12 1 3 false :=
  pass (d:=12) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1213 Tilt.data_ok
    Face1213.readyL Face1213.readyR
    EdenSeven.R12130.rightSeal EdenSeven.Reprice.Bill12130.checked

theorem done1213 : Size 12 1 3 ∧ Claims Tilt.profit Tilt.tilt 12 1 3 :=
  ⟨boxSize Raw.fitted1213, one_claim full12130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1213

namespace EdenSeven.R12200

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1220 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12200
#print axioms EdenSeven.R12200.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12200 : Claim Tilt.profit Tilt.tilt 12 2 0 false :=
  pass (d:=12) (m:=2) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1220 Tilt.data_ok
    Face1220.readyL Face1220.readyR
    EdenSeven.R12200.rightSeal EdenSeven.Reprice.Bill12200.checked

theorem done1220 : Size 12 2 0 ∧ Claims Tilt.profit Tilt.tilt 12 2 0 :=
  ⟨boxSize Raw.fitted1220, one_claim full12200 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1220

namespace EdenSeven.R12210

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1221 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12210
#print axioms EdenSeven.R12210.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12210 : Claim Tilt.profit Tilt.tilt 12 2 1 false :=
  pass (d:=12) (m:=2) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1221 Tilt.data_ok
    Face1221.readyL Face1221.readyR
    EdenSeven.R12210.rightSeal EdenSeven.Reprice.Bill12210.checked

theorem done1221 : Size 12 2 1 ∧ Claims Tilt.profit Tilt.tilt 12 2 1 :=
  ⟨boxSize Raw.fitted1221, one_claim full12210 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1221

namespace EdenSeven.R12220

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1222 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12220
#print axioms EdenSeven.R12220.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12220 : Claim Tilt.profit Tilt.tilt 12 2 2 false :=
  pass (d:=12) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1222 Tilt.data_ok
    Face1222.readyL Face1222.readyR
    EdenSeven.R12220.rightSeal EdenSeven.Reprice.Bill12220.checked

theorem done1222 : Size 12 2 2 ∧ Claims Tilt.profit Tilt.tilt 12 2 2 :=
  ⟨boxSize Raw.fitted1222, one_claim full12220 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1222

namespace EdenSeven.R12230

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1223 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12230
#print axioms EdenSeven.R12230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12230 : Claim Tilt.profit Tilt.tilt 12 2 3 false :=
  pass (d:=12) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1223 Tilt.data_ok
    Face1223.readyL Face1223.readyR
    EdenSeven.R12230.rightSeal EdenSeven.Reprice.Bill12230.checked

theorem done1223 : Size 12 2 3 ∧ Claims Tilt.profit Tilt.tilt 12 2 3 :=
  ⟨boxSize Raw.fitted1223, one_claim full12230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1223

namespace EdenSeven.R12300

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1230 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12300
#print axioms EdenSeven.R12300.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12300 : Claim Tilt.profit Tilt.tilt 12 3 0 false :=
  pass (d:=12) (m:=3) (n:=0) (g:=false)
    (by decide +kernel) Raw.fitted1230 Tilt.data_ok
    Face1230.readyL Face1230.readyR
    EdenSeven.R12300.rightSeal EdenSeven.Reprice.Bill12300.checked

theorem done1230 : Size 12 3 0 ∧ Claims Tilt.profit Tilt.tilt 12 3 0 :=
  ⟨boxSize Raw.fitted1230, one_claim full12300 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1230

namespace EdenSeven.R12310

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1231 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12310
#print axioms EdenSeven.R12310.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12310 : Claim Tilt.profit Tilt.tilt 12 3 1 false :=
  pass (d:=12) (m:=3) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted1231 Tilt.data_ok
    Face1231.readyL Face1231.readyR
    EdenSeven.R12310.rightSeal EdenSeven.Reprice.Bill12310.checked

theorem done1231 : Size 12 3 1 ∧ Claims Tilt.profit Tilt.tilt 12 3 1 :=
  ⟨boxSize Raw.fitted1231, one_claim full12310 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1231

namespace EdenSeven.R12320

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1232 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12320
#print axioms EdenSeven.R12320.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12320 : Claim Tilt.profit Tilt.tilt 12 3 2 false :=
  pass (d:=12) (m:=3) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted1232 Tilt.data_ok
    Face1232.readyL Face1232.readyR
    EdenSeven.R12320.rightSeal EdenSeven.Reprice.Bill12320.checked

theorem done1232 : Size 12 3 2 ∧ Claims Tilt.profit Tilt.tilt 12 3 2 :=
  ⟨boxSize Raw.fitted1232, one_claim full12320 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1232

namespace EdenSeven.R12330

theorem rightSeal : guard forest = true ∧ twin forest book 12 flagR 0 c1233 = true :=
  ⟨clean,region_full colsCount side0to324.valid⟩

end EdenSeven.R12330
#print axioms EdenSeven.R12330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full12330 : Claim Tilt.profit Tilt.tilt 12 3 3 false :=
  pass (d:=12) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted1233 Tilt.data_ok
    Face1233.readyL Face1233.readyR
    EdenSeven.R12330.rightSeal EdenSeven.Reprice.Bill12330.checked

theorem done1233 : Size 12 3 3 ∧ Claims Tilt.profit Tilt.tilt 12 3 3 :=
  ⟨boxSize Raw.fitted1233, one_claim full12330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done1233

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector12 (m n : ℕ) (h : Raw.central 12 m n) :
    Size 12 m n ∧ Claims Tilt.profit Tilt.tilt 12 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done1200
  · exact done1201
  · exact done1202
  · exact done1203
  · exact done1210
  · exact done1211
  · exact done1212
  · exact done1213
  · exact done1220
  · exact done1221
  · exact done1222
  · exact done1223
  · exact done1230
  · exact done1231
  · exact done1232
  · exact done1233

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector12
