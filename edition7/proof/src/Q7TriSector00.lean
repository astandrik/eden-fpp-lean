import Q7TriClose0000
import Q7TriLink
import Q7TriSheet0001
import Q7RawFit0001
import Q7SStampA00010
import Q7TriSeal00010
import Q7TriSheet0002
import Q7RawFit0002
import Q7SStampA00020
import Q7TriSeal00020
import Q7TriSheet0003
import Q7RawFit0003
import Q7SStampA00030
import Q7TriSeal00030
import Q7TriSheet0011
import Q7RawFit0011
import Q7SStampA00110
import Q7TriSeal00110
import Q7SStampA00111
import Q7TriSeal00111
import Q7TriClose0012
import Q7TriSheet0013
import Q7RawFit0013
import Q7SStampA00130
import Q7TriSeal00130
import Q7TriSheet0022
import Q7RawFit0022
import Q7SStampA00220
import Q7TriSeal00220
import Q7SStampA00221
import Q7TriSeal00221
import Q7TriSheet0023
import Q7RawFit0023
import Q7SStampA00230
import Q7TriSeal00230
import Q7TriSheet0033
import Q7RawFit0033
import Q7SStampA00330
import Q7TriSeal00330

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00010 : Claim Tilt.profit Tilt.tilt 0 0 1 false :=
  pass (d:=0) (m:=0) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0001 Tilt.data_ok
    Face0001.readyL Face0001.readyR
    EdenSeven.R00010.rightSeal EdenSeven.Reprice.Bill00010.checked

theorem done0001 : Size 0 0 1 ∧ Claims Tilt.profit Tilt.tilt 0 0 1 :=
  ⟨boxSize Raw.fitted0001, one_claim full00010 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0001

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00020 : Claim Tilt.profit Tilt.tilt 0 0 2 false :=
  pass (d:=0) (m:=0) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0002 Tilt.data_ok
    Face0002.readyL Face0002.readyR
    EdenSeven.R00020.rightSeal EdenSeven.Reprice.Bill00020.checked

theorem done0002 : Size 0 0 2 ∧ Claims Tilt.profit Tilt.tilt 0 0 2 :=
  ⟨boxSize Raw.fitted0002, one_claim full00020 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0002

namespace EdenSeven.R00030

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0003 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00030
#print axioms EdenSeven.R00030.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00030 : Claim Tilt.profit Tilt.tilt 0 0 3 false :=
  pass (d:=0) (m:=0) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0003 Tilt.data_ok
    Face0003.readyL Face0003.readyR
    EdenSeven.R00030.rightSeal EdenSeven.Reprice.Bill00030.checked

theorem done0003 : Size 0 0 3 ∧ Claims Tilt.profit Tilt.tilt 0 0 3 :=
  ⟨boxSize Raw.fitted0003, one_claim full00030 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0003

namespace EdenSeven.R00110

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0011 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00110
#print axioms EdenSeven.R00110.rightSeal

namespace EdenSeven.R00111

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0011 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00111
#print axioms EdenSeven.R00111.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00110 : Claim Tilt.profit Tilt.tilt 0 1 1 false :=
  pass (d:=0) (m:=1) (n:=1) (g:=false)
    (by decide +kernel) Raw.fitted0011 Tilt.data_ok
    Face0011.readyL Face0011.readyR
    EdenSeven.R00110.rightSeal EdenSeven.Reprice.Bill00110.checked

theorem full00111 : Claim Tilt.profit Tilt.tilt 0 1 1 true :=
  pass (d:=0) (m:=1) (n:=1) (g:=true)
    (by decide +kernel) Raw.fitted0011 Tilt.data_ok
    Face0011.readyL Face0011.readyR
    EdenSeven.R00111.rightSeal EdenSeven.Reprice.Bill00111.checked

theorem done0011 : Size 0 1 1 ∧ Claims Tilt.profit Tilt.tilt 0 1 1 :=
  ⟨boxSize Raw.fitted0011, two_claims full00110 full00111⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0011

namespace EdenSeven.R00130

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0013 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00130
#print axioms EdenSeven.R00130.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00130 : Claim Tilt.profit Tilt.tilt 0 1 3 false :=
  pass (d:=0) (m:=1) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0013 Tilt.data_ok
    Face0013.readyL Face0013.readyR
    EdenSeven.R00130.rightSeal EdenSeven.Reprice.Bill00130.checked

theorem done0013 : Size 0 1 3 ∧ Claims Tilt.profit Tilt.tilt 0 1 3 :=
  ⟨boxSize Raw.fitted0013, one_claim full00130 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0013

namespace EdenSeven.R00220

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0022 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00220
#print axioms EdenSeven.R00220.rightSeal

namespace EdenSeven.R00221

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0022 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00221
#print axioms EdenSeven.R00221.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00220 : Claim Tilt.profit Tilt.tilt 0 2 2 false :=
  pass (d:=0) (m:=2) (n:=2) (g:=false)
    (by decide +kernel) Raw.fitted0022 Tilt.data_ok
    Face0022.readyL Face0022.readyR
    EdenSeven.R00220.rightSeal EdenSeven.Reprice.Bill00220.checked

theorem full00221 : Claim Tilt.profit Tilt.tilt 0 2 2 true :=
  pass (d:=0) (m:=2) (n:=2) (g:=true)
    (by decide +kernel) Raw.fitted0022 Tilt.data_ok
    Face0022.readyL Face0022.readyR
    EdenSeven.R00221.rightSeal EdenSeven.Reprice.Bill00221.checked

theorem done0022 : Size 0 2 2 ∧ Claims Tilt.profit Tilt.tilt 0 2 2 :=
  ⟨boxSize Raw.fitted0022, two_claims full00220 full00221⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0022

namespace EdenSeven.R00230

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0023 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00230
#print axioms EdenSeven.R00230.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00230 : Claim Tilt.profit Tilt.tilt 0 2 3 false :=
  pass (d:=0) (m:=2) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0023 Tilt.data_ok
    Face0023.readyL Face0023.readyR
    EdenSeven.R00230.rightSeal EdenSeven.Reprice.Bill00230.checked

theorem done0023 : Size 0 2 3 ∧ Claims Tilt.profit Tilt.tilt 0 2 3 :=
  ⟨boxSize Raw.fitted0023, one_claim full00230 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0023

namespace EdenSeven.R00330

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0033 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00330
#print axioms EdenSeven.R00330.rightSeal

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem full00330 : Claim Tilt.profit Tilt.tilt 0 3 3 false :=
  pass (d:=0) (m:=3) (n:=3) (g:=false)
    (by decide +kernel) Raw.fitted0033 Tilt.data_ok
    Face0033.readyL Face0033.readyR
    EdenSeven.R00330.rightSeal EdenSeven.Reprice.Bill00330.checked

theorem done0033 : Size 0 3 3 ∧ Claims Tilt.profit Tilt.tilt 0 3 3 :=
  ⟨boxSize Raw.fitted0033, one_claim full00330 (by unfold shared; omega)⟩

end EdenQuad.Tri
#print axioms EdenQuad.Tri.done0033

namespace EdenQuad.Tri
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice

theorem sector00 (m n : ℕ) (h : Raw.central 0 m n) :
    Size 0 m n ∧ Claims Tilt.profit Tilt.tilt 0 m n := by
  unfold Raw.central at h
  rcases (show m=0 ∨ m=1 ∨ m=2 ∨ m=3 by omega) with rfl|rfl|rfl|rfl <;>
    rcases (show n=0 ∨ n=1 ∨ n=2 ∨ n=3 by omega) with rfl|rfl|rfl|rfl
  · exact done0000
  · exact done0001
  · exact done0002
  · exact done0003
  · omega
  · exact done0011
  · exact done0012
  · exact done0013
  · omega
  · omega
  · exact done0022
  · exact done0023
  · omega
  · omega
  · omega
  · exact done0033

end EdenQuad.Tri
#print axioms EdenQuad.Tri.sector00
