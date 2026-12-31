import X7BookComplete
import X7Route
import X7Numeric430R0
import X7Numeric431R0
import X7Numeric432R0
import X7Numeric433R0
import X7Numeric434R0
import X7Numeric435R0
import X7Numeric436R0
import X7Numeric437R0
import X7Numeric438R0
import X7Numeric439R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A430_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v6
    (fun a b ↦ (Route.aux (Shared.D430.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_7) aux0_875
end Raw1329.A430_0

namespace Signed1329.Shared.D430
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A430_0.sign
end Signed1329.Shared.D430
#print axioms Signed1329.Shared.D430.verified
namespace Raw1329.A431_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v10 View.v6
    (fun a b ↦ (Route.aux (Shared.D431.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_2) aux0_875
end Raw1329.A431_0

namespace Signed1329.Shared.D431
theorem verified : Route.Covers 0 cells [(Raw1329.View.v10,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A431_0.sign
end Signed1329.Shared.D431
#print axioms Signed1329.Shared.D431.verified
namespace Raw1329.A432_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v3 View.v6
    (fun a b ↦ (Route.aux (Shared.D432.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_14) aux0_875
end Raw1329.A432_0

namespace Signed1329.Shared.D432
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A432_0.sign
end Signed1329.Shared.D432
#print axioms Signed1329.Shared.D432.verified
namespace Raw1329.A433_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v12 View.v6
    (fun a b ↦ (Route.aux (Shared.D433.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_3) aux0_875
end Raw1329.A433_0

namespace Signed1329.Shared.D433
theorem verified : Route.Covers 0 cells [(Raw1329.View.v12,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A433_0.sign
end Signed1329.Shared.D433
#print axioms Signed1329.Shared.D433.verified
namespace Raw1329.A434_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v6
    (fun a b ↦ (Route.aux (Shared.D434.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_10) aux0_875
end Raw1329.A434_0

namespace Signed1329.Shared.D434
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A434_0.sign
end Signed1329.Shared.D434
#print axioms Signed1329.Shared.D434.verified
namespace Raw1329.A435_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v6
    (fun a b ↦ (Route.aux (Shared.D435.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_8) aux0_875
end Raw1329.A435_0

namespace Signed1329.Shared.D435
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A435_0.sign
end Signed1329.Shared.D435
#print axioms Signed1329.Shared.D435.verified
namespace Raw1329.A436_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v6
    (fun a b ↦ (Route.aux (Shared.D436.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_7) aux0_875
end Raw1329.A436_0

namespace Signed1329.Shared.D436
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A436_0.sign
end Signed1329.Shared.D436
#print axioms Signed1329.Shared.D436.verified
namespace Raw1329.A437_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D437.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_26) aux0_875
end Raw1329.A437_0

namespace Signed1329.Shared.D437
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A437_0.sign
end Signed1329.Shared.D437
#print axioms Signed1329.Shared.D437.verified
namespace Raw1329.A438_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D438.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A438_0

namespace Signed1329.Shared.D438
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A438_0.sign
end Signed1329.Shared.D438
#print axioms Signed1329.Shared.D438.verified
namespace Raw1329.A439_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D439.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A439_0

namespace Signed1329.Shared.D439
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A439_0.sign
end Signed1329.Shared.D439
#print axioms Signed1329.Shared.D439.verified
