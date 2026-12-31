import Q7TriPay1023
import Q7TriStart
import Q7TriEnd00
import Q7TriEnd10

namespace EdenQuad.Tri.Face1023
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 40000000
open EdenQuad.Paid EdenQuad.GridFee EdenSeven.Reprice
open EdenSeven.Reprice.V1023

theorem Lx1ok : Value Lx1 (Tilt.profit (GridFee.left 10 2)) := by
  unfold Value Strips
  decide +kernel

theorem Rx1ok : Value Rx1 (Tilt.profit (GridFee.right 3)) := by
  unfold Value Strips
  decide +kernel

theorem Lx2ok : Value Lx2 (midway Rx1 (GridFee.left 10 2)) := by
  unfold Value Strips
  decide +kernel

theorem Rx2ok : Value Rx2 (midway Lx1 (GridFee.right 3)) := by
  unfold Value Strips
  decide +kernel

theorem Lx3ok : Value Lx3 (midway Lx4 (GridFee.left 10 2)) := by
  unfold Value Strips
  decide +kernel

theorem Rx3ok : Value Rx3 (midway Lx4 (GridFee.right 3)) := by
  unfold Value Strips
  decide +kernel

theorem Lx4ok : Value Lx4 (fun p ↦ Tilt.tilt p.1) := by
  unfold Value Strips
  decide +kernel

theorem Rx4ok : Value Rx4 (fun p ↦ Tilt.tilt (p.1-(GridFee.left 10 2).h)) := by
  unfold Value Strips
  decide +kernel

theorem readyL : Sheet Tilt.profit Tilt.tilt (GridFee.left 10 2) (GridFee.right 3) payL := by
  have price (r : Row) : Bounded (Tilt.profit r) := Tilt.data_ok.1 r
  have h : Bounded (fun p ↦ Tilt.tilt p.1) := fun p ↦ Tilt.data_ok.2.2 _
  have valid : -16 ≤ (GridFee.left 10 2).h ∧ (GridFee.left 10 2).h ≤ 0 := by decide +kernel
  exact sheet_of_inputs Tilt.data_ok start last10 Lx1ok
    (second_cert (price (GridFee.right 3)) Rx1ok valid Lx2ok)
    (second_cert h Lx4ok valid Lx3ok)
    (by simpa only [GridFee.right,sub_zero] using Lx4ok)

theorem readyR : Sheet Tilt.profit Tilt.tilt (GridFee.right 3) (GridFee.left 10 2) payR := by
  have price (r : Row) : Bounded (Tilt.profit r) := Tilt.data_ok.1 r
  have h : Bounded (fun p ↦ Tilt.tilt p.1) := fun p ↦ Tilt.data_ok.2.2 _
  have valid : -16 ≤ (GridFee.right 3).h ∧ (GridFee.right 3).h ≤ 0 := by decide +kernel
  exact sheet_of_inputs Tilt.data_ok start last00 Rx1ok
    (second_cert (price (GridFee.left 10 2)) Lx1ok valid Rx2ok)
    (second_cert h Lx4ok valid Rx3ok)
    (Rx4ok)

end EdenQuad.Tri.Face1023
#print axioms EdenQuad.Tri.Face1023.readyL
#print axioms EdenQuad.Tri.Face1023.readyR
