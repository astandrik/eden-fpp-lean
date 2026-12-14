import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_1_7_0 : equalClosed 1 0 7 = true := by decide +kernel
private theorem live_1_7_1 : equalClosed 1 1 7 = true := by decide +kernel
private theorem live_1_7_2 : equalClosed 1 2 7 = true := by decide +kernel
private theorem live_1_7_3 : equalClosed 1 3 7 = true := by decide +kernel
private theorem live_1_7_4 : equalClosed 1 4 7 = true := by decide +kernel
private theorem live_1_7_5 : equalClosed 1 5 7 = true := by decide +kernel
private theorem live_1_7_6 : equalClosed 1 6 7 = true := by decide +kernel
private theorem live_1_7_7 : equalClosed 1 7 7 = true := by decide +kernel

theorem same_1_7 : ∀ a < 8, equalClosed 1 a 7 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 1 a 7 = true)) live_1_7_0) live_1_7_1) live_1_7_2) live_1_7_3) live_1_7_4) live_1_7_5) live_1_7_6) live_1_7_7)
#print axioms EdenStencil.same_1_7

private theorem live_1_8_0 : equalClosed 1 0 8 = true := by decide +kernel
private theorem live_1_8_1 : equalClosed 1 1 8 = true := by decide +kernel
private theorem live_1_8_2 : equalClosed 1 2 8 = true := by decide +kernel
private theorem live_1_8_3 : equalClosed 1 3 8 = true := by decide +kernel
private theorem live_1_8_4 : equalClosed 1 4 8 = true := by decide +kernel
private theorem live_1_8_5 : equalClosed 1 5 8 = true := by decide +kernel
private theorem live_1_8_6 : equalClosed 1 6 8 = true := by decide +kernel
private theorem live_1_8_7 : equalClosed 1 7 8 = true := by decide +kernel
private theorem live_1_8_8 : equalClosed 1 8 8 = true := by decide +kernel

theorem same_1_8 : ∀ a < 9, equalClosed 1 a 8 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 1 a 8 = true)) live_1_8_0) live_1_8_1) live_1_8_2) live_1_8_3) live_1_8_4) live_1_8_5) live_1_8_6) live_1_8_7) live_1_8_8)
#print axioms EdenStencil.same_1_8

end EdenStencil
