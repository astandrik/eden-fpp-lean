import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_2_0_0 : equalClosed 2 0 0 = true := by decide +kernel

theorem same_2_0 : ∀ a < 1, equalClosed 2 a 0 = true :=
  (add_below (none_below (fun a ↦ equalClosed 2 a 0 = true)) live_2_0_0)
#print axioms EdenStencil.same_2_0

private theorem live_2_1_0 : equalClosed 2 0 1 = true := by decide +kernel
private theorem live_2_1_1 : equalClosed 2 1 1 = true := by decide +kernel

theorem same_2_1 : ∀ a < 2, equalClosed 2 a 1 = true :=
  (add_below (add_below (none_below (fun a ↦ equalClosed 2 a 1 = true)) live_2_1_0) live_2_1_1)
#print axioms EdenStencil.same_2_1

private theorem live_2_2_0 : equalClosed 2 0 2 = true := by decide +kernel
private theorem live_2_2_1 : equalClosed 2 1 2 = true := by decide +kernel
private theorem live_2_2_2 : equalClosed 2 2 2 = true := by decide +kernel

theorem same_2_2 : ∀ a < 3, equalClosed 2 a 2 = true :=
  (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 2 a 2 = true)) live_2_2_0) live_2_2_1) live_2_2_2)
#print axioms EdenStencil.same_2_2

private theorem live_2_3_0 : equalClosed 2 0 3 = true := by decide +kernel
private theorem live_2_3_1 : equalClosed 2 1 3 = true := by decide +kernel
private theorem live_2_3_2 : equalClosed 2 2 3 = true := by decide +kernel
private theorem live_2_3_3 : equalClosed 2 3 3 = true := by decide +kernel

theorem same_2_3 : ∀ a < 4, equalClosed 2 a 3 = true :=
  (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 2 a 3 = true)) live_2_3_0) live_2_3_1) live_2_3_2) live_2_3_3)
#print axioms EdenStencil.same_2_3

private theorem live_2_4_0 : equalClosed 2 0 4 = true := by decide +kernel
private theorem live_2_4_1 : equalClosed 2 1 4 = true := by decide +kernel
private theorem live_2_4_2 : equalClosed 2 2 4 = true := by decide +kernel
private theorem live_2_4_3 : equalClosed 2 3 4 = true := by decide +kernel
private theorem live_2_4_4 : equalClosed 2 4 4 = true := by decide +kernel

theorem same_2_4 : ∀ a < 5, equalClosed 2 a 4 = true :=
  (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 2 a 4 = true)) live_2_4_0) live_2_4_1) live_2_4_2) live_2_4_3) live_2_4_4)
#print axioms EdenStencil.same_2_4

private theorem live_2_5_0 : equalClosed 2 0 5 = true := by decide +kernel
private theorem live_2_5_1 : equalClosed 2 1 5 = true := by decide +kernel
private theorem live_2_5_2 : equalClosed 2 2 5 = true := by decide +kernel
private theorem live_2_5_3 : equalClosed 2 3 5 = true := by decide +kernel
private theorem live_2_5_4 : equalClosed 2 4 5 = true := by decide +kernel
private theorem live_2_5_5 : equalClosed 2 5 5 = true := by decide +kernel

theorem same_2_5 : ∀ a < 6, equalClosed 2 a 5 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 2 a 5 = true)) live_2_5_0) live_2_5_1) live_2_5_2) live_2_5_3) live_2_5_4) live_2_5_5)
#print axioms EdenStencil.same_2_5

end EdenStencil
