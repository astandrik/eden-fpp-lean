import X7BookComplete
import X7Route
import X7Numeric230R0
import X7Numeric231R0
import X7Numeric232R0
import X7Numeric233R0
import X7Numeric234R0
import X7Numeric235R0
import X7Numeric236R0
import X7Numeric237R0
import X7Numeric238R0
import X7Numeric239R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A230_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D230.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_21) aux0_875
end Raw1329.A230_0

namespace Signed1329.Shared.D230
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A230_0.sign
end Signed1329.Shared.D230
#print axioms Signed1329.Shared.D230.verified
namespace Raw1329.A231_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D231.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_23) aux0_875
end Raw1329.A231_0

namespace Signed1329.Shared.D231
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A231_0.sign
end Signed1329.Shared.D231
#print axioms Signed1329.Shared.D231.verified
namespace Raw1329.A232_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D232.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_21) aux0_875
end Raw1329.A232_0

namespace Signed1329.Shared.D232
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A232_0.sign
end Signed1329.Shared.D232
#print axioms Signed1329.Shared.D232.verified
namespace Raw1329.A233_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D233.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_19) aux0_875
end Raw1329.A233_0

namespace Signed1329.Shared.D233
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A233_0.sign
end Signed1329.Shared.D233
#print axioms Signed1329.Shared.D233.verified
namespace Raw1329.A234_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D234.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_19) aux0_875
end Raw1329.A234_0

namespace Signed1329.Shared.D234
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A234_0.sign
end Signed1329.Shared.D234
#print axioms Signed1329.Shared.D234.verified
namespace Raw1329.A235_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D235.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_23) aux0_875
end Raw1329.A235_0

namespace Signed1329.Shared.D235
theorem verified : Route.Covers 8 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A235_0.sign
end Signed1329.Shared.D235
#print axioms Signed1329.Shared.D235.verified
namespace Raw1329.A236_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D236.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_32) aux0_875
end Raw1329.A236_0

namespace Signed1329.Shared.D236
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A236_0.sign
end Signed1329.Shared.D236
#print axioms Signed1329.Shared.D236.verified
namespace Raw1329.A237_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D237.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_30) aux0_875
end Raw1329.A237_0

namespace Signed1329.Shared.D237
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A237_0.sign
end Signed1329.Shared.D237
#print axioms Signed1329.Shared.D237.verified
namespace Raw1329.A238_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D238.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_37) aux0_875
end Raw1329.A238_0

namespace Signed1329.Shared.D238
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A238_0.sign
end Signed1329.Shared.D238
#print axioms Signed1329.Shared.D238.verified
namespace Raw1329.A239_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D239.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_39) aux0_875
end Raw1329.A239_0

namespace Signed1329.Shared.D239
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A239_0.sign
end Signed1329.Shared.D239
#print axioms Signed1329.Shared.D239.verified
