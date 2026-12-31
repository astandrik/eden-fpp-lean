import X7BookComplete
import X7Route
import X7Numeric470R0
import X7Numeric471R0
import X7Numeric472R0
import X7Numeric473R0
import X7Numeric474R0
import X7Numeric475R0
import X7Numeric476R0
import X7Numeric477R0
import X7Numeric478R0
import X7Numeric479R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A470_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D470.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A470_0

namespace Signed1329.Shared.D470
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A470_0.sign
end Signed1329.Shared.D470
#print axioms Signed1329.Shared.D470.verified
namespace Raw1329.A471_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D471.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A471_0

namespace Signed1329.Shared.D471
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A471_0.sign
end Signed1329.Shared.D471
#print axioms Signed1329.Shared.D471.verified
namespace Raw1329.A472_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D472.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_32) aux0_875
end Raw1329.A472_0

namespace Signed1329.Shared.D472
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A472_0.sign
end Signed1329.Shared.D472
#print axioms Signed1329.Shared.D472.verified
namespace Raw1329.A473_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D473.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_33) aux0_875
end Raw1329.A473_0

namespace Signed1329.Shared.D473
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A473_0.sign
end Signed1329.Shared.D473
#print axioms Signed1329.Shared.D473.verified
namespace Raw1329.A474_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D474.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_36) aux0_875
end Raw1329.A474_0

namespace Signed1329.Shared.D474
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A474_0.sign
end Signed1329.Shared.D474
#print axioms Signed1329.Shared.D474.verified
namespace Raw1329.A475_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D475.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_38) aux0_875
end Raw1329.A475_0

namespace Signed1329.Shared.D475
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A475_0.sign
end Signed1329.Shared.D475
#print axioms Signed1329.Shared.D475.verified
namespace Raw1329.A476_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D476.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_27) aux0_875
end Raw1329.A476_0

namespace Signed1329.Shared.D476
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A476_0.sign
end Signed1329.Shared.D476
#print axioms Signed1329.Shared.D476.verified
namespace Raw1329.A477_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D477.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A477_0

namespace Signed1329.Shared.D477
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A477_0.sign
end Signed1329.Shared.D477
#print axioms Signed1329.Shared.D477.verified
namespace Raw1329.A478_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D478.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_38) aux0_875
end Raw1329.A478_0

namespace Signed1329.Shared.D478
theorem verified : Route.Covers 8 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A478_0.sign
end Signed1329.Shared.D478
#print axioms Signed1329.Shared.D478.verified
namespace Raw1329.A479_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D479.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A479_0

namespace Signed1329.Shared.D479
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A479_0.sign
end Signed1329.Shared.D479
#print axioms Signed1329.Shared.D479.verified
