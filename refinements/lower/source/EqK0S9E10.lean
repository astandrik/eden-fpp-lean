import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_9_0 : equalClosed 0 0 9 = true := by decide +kernel
private theorem live_0_9_1 : equalClosed 0 1 9 = true := by decide +kernel
private theorem live_0_9_2 : equalClosed 0 2 9 = true := by decide +kernel
private theorem live_0_9_3 : equalClosed 0 3 9 = true := by decide +kernel
private theorem live_0_9_4 : equalClosed 0 4 9 = true := by decide +kernel
private theorem live_0_9_5 : equalClosed 0 5 9 = true := by decide +kernel
private theorem live_0_9_6 : equalClosed 0 6 9 = true := by decide +kernel
private theorem live_0_9_7 : equalClosed 0 7 9 = true := by decide +kernel
private theorem live_0_9_8 : equalClosed 0 8 9 = true := by decide +kernel
private theorem live_0_9_9 : equalClosed 0 9 9 = true := by decide +kernel

theorem same_0_9 : ∀ a < 10, equalClosed 0 a 9 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 9 = true)) live_0_9_0) live_0_9_1) live_0_9_2) live_0_9_3) live_0_9_4) live_0_9_5) live_0_9_6) live_0_9_7) live_0_9_8) live_0_9_9)
#print axioms EdenStencil.same_0_9

private theorem live_0_10_0 : equalClosed 0 0 10 = true := by decide +kernel
private theorem live_0_10_1 : equalClosed 0 1 10 = true := by decide +kernel
private theorem live_0_10_2 : equalClosed 0 2 10 = true := by decide +kernel
private theorem live_0_10_3 : equalClosed 0 3 10 = true := by decide +kernel
private theorem live_0_10_4 : equalClosed 0 4 10 = true := by decide +kernel
private theorem live_0_10_5 : equalClosed 0 5 10 = true := by decide +kernel
private theorem live_0_10_6 : equalClosed 0 6 10 = true := by decide +kernel
private theorem live_0_10_7 : equalClosed 0 7 10 = true := by decide +kernel
private theorem live_0_10_8 : equalClosed 0 8 10 = true := by decide +kernel
private theorem live_0_10_9 : equalClosed 0 9 10 = true := by decide +kernel
private theorem live_0_10_10 : equalClosed 0 10 10 = true := by decide +kernel

theorem same_0_10 : ∀ a < 11, equalClosed 0 a 10 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 10 = true)) live_0_10_0) live_0_10_1) live_0_10_2) live_0_10_3) live_0_10_4) live_0_10_5) live_0_10_6) live_0_10_7) live_0_10_8) live_0_10_9) live_0_10_10)
#print axioms EdenStencil.same_0_10

end EdenStencil
