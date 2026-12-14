import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_0_0 : equalClosed 0 0 0 = true := by decide +kernel

theorem same_0_0 : ∀ a < 1, equalClosed 0 a 0 = true :=
  (add_below (none_below (fun a ↦ equalClosed 0 a 0 = true)) live_0_0_0)
#print axioms EdenStencil.same_0_0

private theorem live_0_1_0 : equalClosed 0 0 1 = true := by decide +kernel
private theorem live_0_1_1 : equalClosed 0 1 1 = true := by decide +kernel

theorem same_0_1 : ∀ a < 2, equalClosed 0 a 1 = true :=
  (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 1 = true)) live_0_1_0) live_0_1_1)
#print axioms EdenStencil.same_0_1

private theorem live_0_2_0 : equalClosed 0 0 2 = true := by decide +kernel
private theorem live_0_2_1 : equalClosed 0 1 2 = true := by decide +kernel
private theorem live_0_2_2 : equalClosed 0 2 2 = true := by decide +kernel

theorem same_0_2 : ∀ a < 3, equalClosed 0 a 2 = true :=
  (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 2 = true)) live_0_2_0) live_0_2_1) live_0_2_2)
#print axioms EdenStencil.same_0_2

end EdenStencil
