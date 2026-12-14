import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_3_0_0 : equalClosed 3 0 0 = true := by decide +kernel

theorem same_3_0 : ∀ a < 1, equalClosed 3 a 0 = true :=
  (add_below (none_below (fun a ↦ equalClosed 3 a 0 = true)) live_3_0_0)
#print axioms EdenStencil.same_3_0

private theorem live_3_1_0 : equalClosed 3 0 1 = true := by decide +kernel
private theorem live_3_1_1 : equalClosed 3 1 1 = true := by decide +kernel

theorem same_3_1 : ∀ a < 2, equalClosed 3 a 1 = true :=
  (add_below (add_below (none_below (fun a ↦ equalClosed 3 a 1 = true)) live_3_1_0) live_3_1_1)
#print axioms EdenStencil.same_3_1

private theorem live_3_2_0 : equalClosed 3 0 2 = true := by decide +kernel
private theorem live_3_2_1 : equalClosed 3 1 2 = true := by decide +kernel
private theorem live_3_2_2 : equalClosed 3 2 2 = true := by decide +kernel

theorem same_3_2 : ∀ a < 3, equalClosed 3 a 2 = true :=
  (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 3 a 2 = true)) live_3_2_0) live_3_2_1) live_3_2_2)
#print axioms EdenStencil.same_3_2

private theorem live_3_3_0 : equalClosed 3 0 3 = true := by decide +kernel
private theorem live_3_3_1 : equalClosed 3 1 3 = true := by decide +kernel
private theorem live_3_3_2 : equalClosed 3 2 3 = true := by decide +kernel
private theorem live_3_3_3 : equalClosed 3 3 3 = true := by decide +kernel

theorem same_3_3 : ∀ a < 4, equalClosed 3 a 3 = true :=
  (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 3 a 3 = true)) live_3_3_0) live_3_3_1) live_3_3_2) live_3_3_3)
#print axioms EdenStencil.same_3_3

private theorem live_3_4_0 : equalClosed 3 0 4 = true := by decide +kernel
private theorem live_3_4_1 : equalClosed 3 1 4 = true := by decide +kernel
private theorem live_3_4_2 : equalClosed 3 2 4 = true := by decide +kernel
private theorem live_3_4_3 : equalClosed 3 3 4 = true := by decide +kernel
private theorem live_3_4_4 : equalClosed 3 4 4 = true := by decide +kernel

theorem same_3_4 : ∀ a < 5, equalClosed 3 a 4 = true :=
  (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 3 a 4 = true)) live_3_4_0) live_3_4_1) live_3_4_2) live_3_4_3) live_3_4_4)
#print axioms EdenStencil.same_3_4

end EdenStencil
