import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_1_4_0 : equalClosed 1 0 4 = true := by decide +kernel
private theorem live_1_4_1 : equalClosed 1 1 4 = true := by decide +kernel
private theorem live_1_4_2 : equalClosed 1 2 4 = true := by decide +kernel
private theorem live_1_4_3 : equalClosed 1 3 4 = true := by decide +kernel
private theorem live_1_4_4 : equalClosed 1 4 4 = true := by decide +kernel

theorem same_1_4 : ∀ a < 5, equalClosed 1 a 4 = true :=
  (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 1 a 4 = true)) live_1_4_0) live_1_4_1) live_1_4_2) live_1_4_3) live_1_4_4)
#print axioms EdenStencil.same_1_4

private theorem live_1_5_0 : equalClosed 1 0 5 = true := by decide +kernel
private theorem live_1_5_1 : equalClosed 1 1 5 = true := by decide +kernel
private theorem live_1_5_2 : equalClosed 1 2 5 = true := by decide +kernel
private theorem live_1_5_3 : equalClosed 1 3 5 = true := by decide +kernel
private theorem live_1_5_4 : equalClosed 1 4 5 = true := by decide +kernel
private theorem live_1_5_5 : equalClosed 1 5 5 = true := by decide +kernel

theorem same_1_5 : ∀ a < 6, equalClosed 1 a 5 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 1 a 5 = true)) live_1_5_0) live_1_5_1) live_1_5_2) live_1_5_3) live_1_5_4) live_1_5_5)
#print axioms EdenStencil.same_1_5

private theorem live_1_6_0 : equalClosed 1 0 6 = true := by decide +kernel
private theorem live_1_6_1 : equalClosed 1 1 6 = true := by decide +kernel
private theorem live_1_6_2 : equalClosed 1 2 6 = true := by decide +kernel
private theorem live_1_6_3 : equalClosed 1 3 6 = true := by decide +kernel
private theorem live_1_6_4 : equalClosed 1 4 6 = true := by decide +kernel
private theorem live_1_6_5 : equalClosed 1 5 6 = true := by decide +kernel
private theorem live_1_6_6 : equalClosed 1 6 6 = true := by decide +kernel

theorem same_1_6 : ∀ a < 7, equalClosed 1 a 6 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 1 a 6 = true)) live_1_6_0) live_1_6_1) live_1_6_2) live_1_6_3) live_1_6_4) live_1_6_5) live_1_6_6)
#print axioms EdenStencil.same_1_6

end EdenStencil
