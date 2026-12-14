import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_13_0 : equalClosed 0 0 13 = true := by decide +kernel
private theorem live_0_13_1 : equalClosed 0 1 13 = true := by decide +kernel
private theorem live_0_13_2 : equalClosed 0 2 13 = true := by decide +kernel
private theorem live_0_13_3 : equalClosed 0 3 13 = true := by decide +kernel
private theorem live_0_13_4 : equalClosed 0 4 13 = true := by decide +kernel
private theorem live_0_13_5 : equalClosed 0 5 13 = true := by decide +kernel
private theorem live_0_13_6 : equalClosed 0 6 13 = true := by decide +kernel
private theorem live_0_13_7 : equalClosed 0 7 13 = true := by decide +kernel
private theorem live_0_13_8 : equalClosed 0 8 13 = true := by decide +kernel
private theorem live_0_13_9 : equalClosed 0 9 13 = true := by decide +kernel
private theorem live_0_13_10 : equalClosed 0 10 13 = true := by decide +kernel
private theorem live_0_13_11 : equalClosed 0 11 13 = true := by decide +kernel
private theorem live_0_13_12 : equalClosed 0 12 13 = true := by decide +kernel
private theorem live_0_13_13 : equalClosed 0 13 13 = true := by decide +kernel

theorem same_0_13 : ∀ a < 14, equalClosed 0 a 13 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 13 = true)) live_0_13_0) live_0_13_1) live_0_13_2) live_0_13_3) live_0_13_4) live_0_13_5) live_0_13_6) live_0_13_7) live_0_13_8) live_0_13_9) live_0_13_10) live_0_13_11) live_0_13_12) live_0_13_13)
#print axioms EdenStencil.same_0_13

end EdenStencil
