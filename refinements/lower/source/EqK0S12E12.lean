import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_12_0 : equalClosed 0 0 12 = true := by decide +kernel
private theorem live_0_12_1 : equalClosed 0 1 12 = true := by decide +kernel
private theorem live_0_12_2 : equalClosed 0 2 12 = true := by decide +kernel
private theorem live_0_12_3 : equalClosed 0 3 12 = true := by decide +kernel
private theorem live_0_12_4 : equalClosed 0 4 12 = true := by decide +kernel
private theorem live_0_12_5 : equalClosed 0 5 12 = true := by decide +kernel
private theorem live_0_12_6 : equalClosed 0 6 12 = true := by decide +kernel
private theorem live_0_12_7 : equalClosed 0 7 12 = true := by decide +kernel
private theorem live_0_12_8 : equalClosed 0 8 12 = true := by decide +kernel
private theorem live_0_12_9 : equalClosed 0 9 12 = true := by decide +kernel
private theorem live_0_12_10 : equalClosed 0 10 12 = true := by decide +kernel
private theorem live_0_12_11 : equalClosed 0 11 12 = true := by decide +kernel
private theorem live_0_12_12 : equalClosed 0 12 12 = true := by decide +kernel

theorem same_0_12 : ∀ a < 13, equalClosed 0 a 12 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 12 = true)) live_0_12_0) live_0_12_1) live_0_12_2) live_0_12_3) live_0_12_4) live_0_12_5) live_0_12_6) live_0_12_7) live_0_12_8) live_0_12_9) live_0_12_10) live_0_12_11) live_0_12_12)
#print axioms EdenStencil.same_0_12

end EdenStencil
