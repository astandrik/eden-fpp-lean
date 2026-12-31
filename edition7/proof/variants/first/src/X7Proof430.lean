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
theorem sign : Ray.reduced 0 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D430.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_38) aux0_875
end Raw1329.A430_0

namespace Signed1329.Shared.D430
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A430_0.sign
end Signed1329.Shared.D430
#print axioms Signed1329.Shared.D430.verified
namespace Raw1329.A431_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v9 View.v3
    (fun a b ↦ (Route.aux (Shared.D431.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_22) aux0_875
end Raw1329.A431_0

namespace Signed1329.Shared.D431
theorem verified : Route.Covers 0 cells [(Raw1329.View.v9,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A431_0.sign
end Signed1329.Shared.D431
#print axioms Signed1329.Shared.D431.verified
namespace Raw1329.A432_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v19
    (fun a b ↦ (Route.aux (Shared.D432.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_14) aux0_875
end Raw1329.A432_0

namespace Signed1329.Shared.D432
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A432_0.sign
end Signed1329.Shared.D432
#print axioms Signed1329.Shared.D432.verified
namespace Raw1329.A433_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D433.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_13) aux0_875
end Raw1329.A433_0

namespace Signed1329.Shared.D433
theorem verified : Route.Covers 12 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A433_0.sign
end Signed1329.Shared.D433
#print axioms Signed1329.Shared.D433.verified
namespace Raw1329.A434_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D434.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A434_0

namespace Signed1329.Shared.D434
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A434_0.sign
end Signed1329.Shared.D434
#print axioms Signed1329.Shared.D434.verified
namespace Raw1329.A435_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D435.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A435_0

namespace Signed1329.Shared.D435
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A435_0.sign
end Signed1329.Shared.D435
#print axioms Signed1329.Shared.D435.verified
namespace Raw1329.A436_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v16 View.v19
    (fun a b ↦ (Route.aux (Shared.D436.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A436_0

namespace Signed1329.Shared.D436
theorem verified : Route.Covers 9 cells [(Raw1329.View.v16,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A436_0.sign
end Signed1329.Shared.D436
#print axioms Signed1329.Shared.D436.verified
namespace Raw1329.A437_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D437.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A437_0

namespace Signed1329.Shared.D437
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A437_0.sign
end Signed1329.Shared.D437
#print axioms Signed1329.Shared.D437.verified
namespace Raw1329.A438_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D438.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_10) aux0_875
end Raw1329.A438_0

namespace Signed1329.Shared.D438
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A438_0.sign
end Signed1329.Shared.D438
#print axioms Signed1329.Shared.D438.verified
namespace Raw1329.A439_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v19
    (fun a b ↦ (Route.aux (Shared.D439.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A439_0

namespace Signed1329.Shared.D439
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A439_0.sign
end Signed1329.Shared.D439
#print axioms Signed1329.Shared.D439.verified
