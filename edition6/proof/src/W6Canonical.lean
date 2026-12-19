import W6BitsGoal
import W6Quick
import W6LiftTree
import W6LiftBits
import X6SheetIndex

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1184
open Finset

/-! The two independent environments use precisely the same numerical
functions. The named equality for the traversal of each of the two
trees was proved by structural induction before specializing it. -/

theorem lower_laws : Serial1184.Signed1184.Layout.matrixOf = Signed1184.Layout.matrixOf := rfl
theorem class_of : Serial1184.Signed1184.Layout.classOf = Signed1184.Layout.classOf := rfl
theorem limit_of : Serial1184.Signed1184.Layout.limitOf = Signed1184.Layout.limitOf := rfl

theorem same_token (d u v p m : ℕ) (hd : d < 21) :
    Serial1184.Signed1184.Layout.directTest d u v p m =
      Signed1184.Layout.token d u v p m := by
  simp only [Serial1184.Signed1184.Layout.directTest,Signed1184.Layout.token,
    lower_laws,class_of,limit_of,decision_id,Aligned1184.aligned_eq p m _ d _ hd]
  rfl

theorem left_id : Serial1184.Fast1184.liveL = Fast1184.liveL := rfl
theorem kernel_id : Serial1184.Fast1184.liveK = Fast1184.liveK := rfl
theorem convolution_id : Serial1184.Fast1184.liveB = Fast1184.liveB := rfl
theorem move_id : Serial1184.Fast1184.actions = Fast1184.actions := rfl

theorem packet_id : Serial1184.Fast1184.packet = Fast1184.packet := by
  funext d u v
  rw [Serial1184.Fast1184.packet,Fast1184.packet,blended,left_id,kernel_id,convolution_id,move_id]
  rfl

theorem test_id (d u v : ℕ) (hd : d < 21) :
    Serial1184.Signed1184.Layout.run d u v =
      Signed1184.Layout.token d u v (Fast1184.packet d u v) (Fast1184.center d) := by
  rw [Serial1184.Signed1184.Layout.run,packet_id,center,same_token _ _ _ _ _ hd]

theorem claims (h : ∀ (d u v : ℕ), d < 21 → u < 11 → v < 11 → (d=0 → u≤v) →
      Serial1184.Signed1184.Layout.run d u v = true) :
    Signed1184.Layout.Claims Fast1184.packet Fast1184.center := by
  intro d u v hd hu hv hs
  rw [← test_id _ _ _ hd]
  exact h d u v hd hu hv hs

#print axioms Bridge1184.lower_laws
#print axioms Bridge1184.class_of
#print axioms Bridge1184.limit_of
#print axioms Bridge1184.same_token
#print axioms Bridge1184.left_id
#print axioms Bridge1184.kernel_id
#print axioms Bridge1184.convolution_id
#print axioms Bridge1184.move_id
#print axioms Bridge1184.packet_id
#print axioms Bridge1184.test_id
#print axioms Bridge1184.claims
end Bridge1184
