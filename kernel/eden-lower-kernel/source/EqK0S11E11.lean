import EqualLive
namespace EdenStencil
set_option Elab.async false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
private theorem live_0_11_0 : equalClosed 0 0 11 = true := by decide +kernel
private theorem live_0_11_1 : equalClosed 0 1 11 = true := by decide +kernel
private theorem live_0_11_2 : equalClosed 0 2 11 = true := by decide +kernel
private theorem live_0_11_3 : equalClosed 0 3 11 = true := by decide +kernel
private theorem live_0_11_4 : equalClosed 0 4 11 = true := by decide +kernel
private theorem live_0_11_5 : equalClosed 0 5 11 = true := by decide +kernel
private theorem live_0_11_6 : equalClosed 0 6 11 = true := by decide +kernel
private theorem live_0_11_7 : equalClosed 0 7 11 = true := by decide +kernel
private theorem live_0_11_8 : equalClosed 0 8 11 = true := by decide +kernel
private theorem live_0_11_9 : equalClosed 0 9 11 = true := by decide +kernel
private theorem live_0_11_10 : equalClosed 0 10 11 = true := by decide +kernel
private theorem live_0_11_11 : equalClosed 0 11 11 = true := by decide +kernel

theorem same_0_11 : ∀ a < 12, equalClosed 0 a 11 = true :=
  (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (add_below (none_below (fun a ↦ equalClosed 0 a 11 = true)) live_0_11_0) live_0_11_1) live_0_11_2) live_0_11_3) live_0_11_4) live_0_11_5) live_0_11_6) live_0_11_7) live_0_11_8) live_0_11_9) live_0_11_10) live_0_11_11)
#print axioms EdenStencil.same_0_11

end EdenStencil
