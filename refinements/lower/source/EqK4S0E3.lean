import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_4_0_0 : equalClosed 4 0 0 = true := by decide +kernel

theorem same_4_0 : ∀ a < 1, equalClosed 4 a 0 = true :=
  (add_below (none_below (fun a ↦ equalClosed 4 a 0 = true)) live_4_0_0)
#print axioms EdenStencil.same_4_0

private theorem live_4_1_0 : equalClosed 4 0 1 = true := by decide +kernel
private theorem live_4_1_1 : equalClosed 4 1 1 = true := by decide +kernel

theorem same_4_1 : ∀ a < 2, equalClosed 4 a 1 = true :=
  (add_below (add_below (none_below (fun a ↦ equalClosed 4 a 1 = true)) live_4_1_0) live_4_1_1)
#print axioms EdenStencil.same_4_1

private theorem live_4_2_0 : equalClosed 4 0 2 = true := by decide +kernel
private theorem live_4_2_1 : equalClosed 4 1 2 = true := by decide +kernel
private theorem live_4_2_2 : equalClosed 4 2 2 = true := by decide +kernel

theorem same_4_2 : ∀ a < 3, equalClosed 4 a 2 = true :=
  (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 4 a 2 = true)) live_4_2_0) live_4_2_1) live_4_2_2)
#print axioms EdenStencil.same_4_2

private theorem live_4_3_0 : equalClosed 4 0 3 = true := by decide +kernel
private theorem live_4_3_1 : equalClosed 4 1 3 = true := by decide +kernel
private theorem live_4_3_2 : equalClosed 4 2 3 = true := by decide +kernel
private theorem live_4_3_3 : equalClosed 4 3 3 = true := by decide +kernel

theorem same_4_3 : ∀ a < 4, equalClosed 4 a 3 = true :=
  (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 4 a 3 = true)) live_4_3_0) live_4_3_1) live_4_3_2) live_4_3_3)
#print axioms EdenStencil.same_4_3

end EdenStencil
