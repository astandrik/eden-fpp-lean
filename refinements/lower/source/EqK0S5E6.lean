import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_5_0 : equalClosed 0 0 5 = true := by decide +kernel
private theorem live_0_5_1 : equalClosed 0 1 5 = true := by decide +kernel
private theorem live_0_5_2 : equalClosed 0 2 5 = true := by decide +kernel
private theorem live_0_5_3 : equalClosed 0 3 5 = true := by decide +kernel
private theorem live_0_5_4 : equalClosed 0 4 5 = true := by decide +kernel
private theorem live_0_5_5 : equalClosed 0 5 5 = true := by decide +kernel

theorem same_0_5 : ∀ a < 6, equalClosed 0 a 5 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 5 = true)) live_0_5_0) live_0_5_1) live_0_5_2) live_0_5_3) live_0_5_4) live_0_5_5)
#print axioms EdenStencil.same_0_5

private theorem live_0_6_0 : equalClosed 0 0 6 = true := by decide +kernel
private theorem live_0_6_1 : equalClosed 0 1 6 = true := by decide +kernel
private theorem live_0_6_2 : equalClosed 0 2 6 = true := by decide +kernel
private theorem live_0_6_3 : equalClosed 0 3 6 = true := by decide +kernel
private theorem live_0_6_4 : equalClosed 0 4 6 = true := by decide +kernel
private theorem live_0_6_5 : equalClosed 0 5 6 = true := by decide +kernel
private theorem live_0_6_6 : equalClosed 0 6 6 = true := by decide +kernel

theorem same_0_6 : ∀ a < 7, equalClosed 0 a 6 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 6 = true)) live_0_6_0) live_0_6_1) live_0_6_2) live_0_6_3) live_0_6_4) live_0_6_5) live_0_6_6)
#print axioms EdenStencil.same_0_6

end EdenStencil
