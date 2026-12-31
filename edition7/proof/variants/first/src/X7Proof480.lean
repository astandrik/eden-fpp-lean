import X7BookComplete
import X7Route
import X7Numeric480R0
import X7Numeric481R0
import X7Numeric482R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A480_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D480.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_17) aux0_875
end Raw1329.A480_0

namespace Signed1329.Shared.D480
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A480_0.sign
end Signed1329.Shared.D480
#print axioms Signed1329.Shared.D480.verified
namespace Raw1329.A481_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D481.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_18) aux0_875
end Raw1329.A481_0

namespace Signed1329.Shared.D481
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A481_0.sign
end Signed1329.Shared.D481
#print axioms Signed1329.Shared.D481.verified
namespace Raw1329.A482_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v9 View.v4
    (fun a b ↦ (Route.aux (Shared.D482.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_20) aux0_875
end Raw1329.A482_0

namespace Signed1329.Shared.D482
theorem verified : Route.Covers 0 cells [(Raw1329.View.v9,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A482_0.sign
end Signed1329.Shared.D482
#print axioms Signed1329.Shared.D482.verified
