import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_7_0 : equalClosed 0 0 7 = true := by decide +kernel
private theorem live_0_7_1 : equalClosed 0 1 7 = true := by decide +kernel
private theorem live_0_7_2 : equalClosed 0 2 7 = true := by decide +kernel
private theorem live_0_7_3 : equalClosed 0 3 7 = true := by decide +kernel
private theorem live_0_7_4 : equalClosed 0 4 7 = true := by decide +kernel
private theorem live_0_7_5 : equalClosed 0 5 7 = true := by decide +kernel
private theorem live_0_7_6 : equalClosed 0 6 7 = true := by decide +kernel
private theorem live_0_7_7 : equalClosed 0 7 7 = true := by decide +kernel

theorem same_0_7 : ∀ a < 8, equalClosed 0 a 7 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 7 = true)) live_0_7_0) live_0_7_1) live_0_7_2) live_0_7_3) live_0_7_4) live_0_7_5) live_0_7_6) live_0_7_7)
#print axioms EdenStencil.same_0_7

private theorem live_0_8_0 : equalClosed 0 0 8 = true := by decide +kernel
private theorem live_0_8_1 : equalClosed 0 1 8 = true := by decide +kernel
private theorem live_0_8_2 : equalClosed 0 2 8 = true := by decide +kernel
private theorem live_0_8_3 : equalClosed 0 3 8 = true := by decide +kernel
private theorem live_0_8_4 : equalClosed 0 4 8 = true := by decide +kernel
private theorem live_0_8_5 : equalClosed 0 5 8 = true := by decide +kernel
private theorem live_0_8_6 : equalClosed 0 6 8 = true := by decide +kernel
private theorem live_0_8_7 : equalClosed 0 7 8 = true := by decide +kernel
private theorem live_0_8_8 : equalClosed 0 8 8 = true := by decide +kernel

theorem same_0_8 : ∀ a < 9, equalClosed 0 a 8 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 8 = true)) live_0_8_0) live_0_8_1) live_0_8_2) live_0_8_3) live_0_8_4) live_0_8_5) live_0_8_6) live_0_8_7) live_0_8_8)
#print axioms EdenStencil.same_0_8

end EdenStencil
