import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_3_0 : equalClosed 0 0 3 = true := by decide +kernel
private theorem live_0_3_1 : equalClosed 0 1 3 = true := by decide +kernel
private theorem live_0_3_2 : equalClosed 0 2 3 = true := by decide +kernel
private theorem live_0_3_3 : equalClosed 0 3 3 = true := by decide +kernel

theorem same_0_3 : ∀ a < 4, equalClosed 0 a 3 = true :=
  (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 3 = true)) live_0_3_0) live_0_3_1) live_0_3_2) live_0_3_3)
#print axioms EdenStencil.same_0_3

private theorem live_0_4_0 : equalClosed 0 0 4 = true := by decide +kernel
private theorem live_0_4_1 : equalClosed 0 1 4 = true := by decide +kernel
private theorem live_0_4_2 : equalClosed 0 2 4 = true := by decide +kernel
private theorem live_0_4_3 : equalClosed 0 3 4 = true := by decide +kernel
private theorem live_0_4_4 : equalClosed 0 4 4 = true := by decide +kernel

theorem same_0_4 : ∀ a < 5, equalClosed 0 a 4 = true :=
  (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 4 = true)) live_0_4_0) live_0_4_1) live_0_4_2) live_0_4_3) live_0_4_4)
#print axioms EdenStencil.same_0_4

end EdenStencil
