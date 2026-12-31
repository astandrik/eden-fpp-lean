import X7BookComplete
import X7Route
import X7Numeric230R0
import X7Numeric231R0
import X7Numeric232R0
import X7Numeric232R1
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
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v23
    (fun a b ↦ (Route.aux (Shared.D230.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask23]; exact r0_16) aux0_875
end Raw1329.A230_0

namespace Signed1329.Shared.D230
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v23)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A230_0.sign
end Signed1329.Shared.D230
#print axioms Signed1329.Shared.D230.verified
namespace Raw1329.A231_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v7 View.v23
    (fun a b ↦ (Route.aux (Shared.D231.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask23]; exact r0_3) aux0_875
end Raw1329.A231_0

namespace Signed1329.Shared.D231
theorem verified : Route.Covers 0 cells [(Raw1329.View.v7,Raw1329.View.v23)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A231_0.sign
end Signed1329.Shared.D231
#print axioms Signed1329.Shared.D231.verified
namespace Raw1329.A232_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v17 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask17]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v17 View.v8
    (fun a b ↦ (Route.aux (Shared.D232.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_30) aux0_875
end Raw1329.A232_0
namespace Raw1329.A232_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v21 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask21]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v21 View.v26
    (fun a b ↦ (Route.aux (Shared.D232.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask26]; exact r0_10) aux0_875
end Raw1329.A232_1

namespace Signed1329.Shared.D232
theorem verified : Route.Covers 0 cells [(Raw1329.View.v17,Raw1329.View.v8),(Raw1329.View.v21,Raw1329.View.v26)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A232_0.sign
  · exact Raw1329.A232_1.sign
end Signed1329.Shared.D232
#print axioms Signed1329.Shared.D232.verified
namespace Raw1329.A233_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v8
    (fun a b ↦ (Route.aux (Shared.D233.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_8) aux0_875
end Raw1329.A233_0

namespace Signed1329.Shared.D233
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v8)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A233_0.sign
end Signed1329.Shared.D233
#print axioms Signed1329.Shared.D233.verified
namespace Raw1329.A234_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v19
    (fun a b ↦ (Route.aux (Shared.D234.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_26) aux0_875
end Raw1329.A234_0

namespace Signed1329.Shared.D234
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A234_0.sign
end Signed1329.Shared.D234
#print axioms Signed1329.Shared.D234.verified
namespace Raw1329.A235_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D235.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_27) aux0_875
end Raw1329.A235_0

namespace Signed1329.Shared.D235
theorem verified : Route.Covers 12 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A235_0.sign
end Signed1329.Shared.D235
#print axioms Signed1329.Shared.D235.verified
namespace Raw1329.A236_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v3 View.v19
    (fun a b ↦ (Route.aux (Shared.D236.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_27) aux0_875
end Raw1329.A236_0

namespace Signed1329.Shared.D236
theorem verified : Route.Covers 12 cells [(Raw1329.View.v3,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A236_0.sign
end Signed1329.Shared.D236
#print axioms Signed1329.Shared.D236.verified
namespace Raw1329.A237_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v4 View.v19
    (fun a b ↦ (Route.aux (Shared.D237.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_30) aux0_875
end Raw1329.A237_0

namespace Signed1329.Shared.D237
theorem verified : Route.Covers 12 cells [(Raw1329.View.v4,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A237_0.sign
end Signed1329.Shared.D237
#print axioms Signed1329.Shared.D237.verified
namespace Raw1329.A238_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D238.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A238_0

namespace Signed1329.Shared.D238
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A238_0.sign
end Signed1329.Shared.D238
#print axioms Signed1329.Shared.D238.verified
namespace Raw1329.A239_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v5 View.v19
    (fun a b ↦ (Route.aux (Shared.D239.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A239_0

namespace Signed1329.Shared.D239
theorem verified : Route.Covers 11 cells [(Raw1329.View.v5,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A239_0.sign
end Signed1329.Shared.D239
#print axioms Signed1329.Shared.D239.verified
