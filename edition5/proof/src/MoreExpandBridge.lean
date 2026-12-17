import MoreSeriesBridge
import MoreDirectBridge
import MoreExpandDefs

namespace Accelerate897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 50000
set_option exponentiation.threshold 512

theorem slabDQuot_eq : slabDQuot = slab := by
  unfold slabDQuot
  rewrite [fastSeries_eq, maskFast_eq]
  exact slabDirect_eq
#print axioms slabDQuot_eq

theorem batchDQuot_eq : batchDQuot = batch := by
  unfold batchDQuot
  rewrite [fastSeries_eq, maskFast_eq]
  exact batchDirect_eq
#print axioms batchDQuot_eq

theorem slabDPower_eq : slabDPower = slab := by
  unfold slabDPower
  rewrite [shiftMul_eq, fastSeries_eq, maskFast_eq]
  exact slabDirect_eq
#print axioms slabDPower_eq

theorem batchDPower_eq : batchDPower = batch := by
  unfold batchDPower
  rewrite [shiftMul_eq, fastSeries_eq, maskFast_eq]
  exact batchDirect_eq
#print axioms batchDPower_eq

theorem slabDClip_eq : slabDClip = slab := by
  unfold slabDClip
  rewrite [cut_eq, fastSeries_eq, maskFast_eq]
  exact slabDirect_eq
#print axioms slabDClip_eq

theorem batchDClip_eq : batchDClip = batch := by
  unfold batchDClip
  rewrite [cut_eq, fastSeries_eq, maskFast_eq]
  exact batchDirect_eq
#print axioms batchDClip_eq

theorem slabDClipShift_eq : slabDClipShift = slab := by
  unfold slabDClipShift
  rewrite [cut_eq, shiftMul_eq, fastSeries_eq, maskFast_eq]
  exact slabDirect_eq
#print axioms slabDClipShift_eq

theorem batchDClipShift_eq : batchDClipShift = batch := by
  unfold batchDClipShift
  rewrite [cut_eq, shiftMul_eq, fastSeries_eq, maskFast_eq]
  exact batchDirect_eq
#print axioms batchDClipShift_eq

end Accelerate897
