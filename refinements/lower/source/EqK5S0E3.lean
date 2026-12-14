import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_5_0_0 : equalClosed 5 0 0 = true := by decide +kernel

theorem same_5_0 : ∀ a < 1, equalClosed 5 a 0 = true :=
  (add_below (none_below (fun a ↦ equalClosed 5 a 0 = true)) live_5_0_0)
#print axioms EdenStencil.same_5_0

private theorem live_5_1_0 : equalClosed 5 0 1 = true := by decide +kernel
private theorem live_5_1_1 : equalClosed 5 1 1 = true := by decide +kernel

theorem same_5_1 : ∀ a < 2, equalClosed 5 a 1 = true :=
  (add_below (add_below (none_below (fun a ↦ equalClosed 5 a 1 = true)) live_5_1_0) live_5_1_1)
#print axioms EdenStencil.same_5_1

private theorem live_5_2_0 : equalClosed 5 0 2 = true := by decide +kernel
private theorem live_5_2_1 : equalClosed 5 1 2 = true := by decide +kernel
private theorem live_5_2_2 : equalClosed 5 2 2 = true := by decide +kernel

theorem same_5_2 : ∀ a < 3, equalClosed 5 a 2 = true :=
  (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 5 a 2 = true)) live_5_2_0) live_5_2_1) live_5_2_2)
#print axioms EdenStencil.same_5_2

private theorem live_5_3_0 : equalClosed 5 0 3 = true := by decide +kernel
private theorem live_5_3_1 : equalClosed 5 1 3 = true := by decide +kernel
private theorem live_5_3_2 : equalClosed 5 2 3 = true := by decide +kernel
private theorem live_5_3_3 : equalClosed 5 3 3 = true := by decide +kernel

theorem same_5_3 : ∀ a < 4, equalClosed 5 a 3 = true :=
  (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 5 a 3 = true)) live_5_3_0) live_5_3_1) live_5_3_2) live_5_3_3)
#print axioms EdenStencil.same_5_3

end EdenStencil
