import X7BookComplete
import X7Route
import X7Numeric500R0
import X7Numeric501R0
import X7Numeric502R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A500_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v5
    (fun a b ↦ (Route.aux (Shared.D500.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_14) aux0_875
end Raw1329.A500_0

namespace Signed1329.Shared.D500
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A500_0.sign
end Signed1329.Shared.D500
#print axioms Signed1329.Shared.D500.verified
namespace Raw1329.A501_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v13
    (fun a b ↦ (Route.aux (Shared.D501.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_38) aux0_875
end Raw1329.A501_0

namespace Signed1329.Shared.D501
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A501_0.sign
end Signed1329.Shared.D501
#print axioms Signed1329.Shared.D501.verified
namespace Raw1329.A502_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v0
    (fun a b ↦ (Route.aux (Shared.D502.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A502_0

namespace Signed1329.Shared.D502
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A502_0.sign
end Signed1329.Shared.D502
#print axioms Signed1329.Shared.D502.verified
