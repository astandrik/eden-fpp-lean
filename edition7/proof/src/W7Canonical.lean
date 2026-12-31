import W7BitsGoal
import W7Quick
import W7LiftTree
import W7LiftBits
import X7SheetIndex

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Bridge1329
open Finset

/-! The two independent environments use precisely the same numerical
functions. The named equality for the traversal of each of the two
trees was proved by structural induction before specializing it. -/

theorem lower_laws : Serial1329.Signed1329.Layout.matrixOf = Signed1329.Layout.matrixOf := rfl
theorem class_of : Serial1329.Signed1329.Layout.classOf = Signed1329.Layout.classOf := rfl
theorem limit_of : Serial1329.Signed1329.Layout.limitOf = Signed1329.Layout.limitOf := rfl

theorem same_token (d u v p m : ℕ) (hd : d < 21) :
    Serial1329.Signed1329.Layout.directTest d u v p m =
      Signed1329.Layout.token d u v p m := by
  simp only [Serial1329.Signed1329.Layout.directTest,Signed1329.Layout.token,
    lower_laws,class_of,limit_of,decision_id,Aligned1329.aligned_eq p m _ d _ hd]
  rfl

theorem left_id : Serial1329.Fast1329.liveL = Fast1329.liveL := rfl
theorem kernel_id : Serial1329.Fast1329.liveK = Fast1329.liveK := rfl
theorem convolution_id : Serial1329.Fast1329.liveB = Fast1329.liveB := rfl
theorem move_id : Serial1329.Fast1329.actions = Fast1329.actions := rfl

theorem packet_id : Serial1329.Fast1329.packet = Fast1329.packet := by
  funext d u v
  rw [Serial1329.Fast1329.packet,Fast1329.packet,blended,left_id,kernel_id,convolution_id,move_id]
  rfl

theorem test_id (d u v : ℕ) (hd : d < 21) :
    Serial1329.Signed1329.Layout.run d u v =
      Signed1329.Layout.token d u v (Fast1329.packet d u v) (Fast1329.center d) := by
  rw [Serial1329.Signed1329.Layout.run,packet_id,center,same_token _ _ _ _ _ hd]

theorem claims (h : ∀ (d u v : ℕ), d < 21 → u < 11 → v < 11 → (d=0 → u≤v) →
      Serial1329.Signed1329.Layout.run d u v = true) :
    Signed1329.Layout.Claims Fast1329.packet Fast1329.center := by
  intro d u v hd hu hv hs
  rw [← test_id _ _ _ hd]
  exact h d u v hd hu hv hs

#print axioms Bridge1329.lower_laws
#print axioms Bridge1329.class_of
#print axioms Bridge1329.limit_of
#print axioms Bridge1329.same_token
#print axioms Bridge1329.left_id
#print axioms Bridge1329.kernel_id
#print axioms Bridge1329.convolution_id
#print axioms Bridge1329.move_id
#print axioms Bridge1329.packet_id
#print axioms Bridge1329.test_id
#print axioms Bridge1329.claims
end Bridge1329
