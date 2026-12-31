import X7BookComplete
import X7Route
import X7Numeric460R0
import X7Numeric461R0
import X7Numeric462R0
import X7Numeric463R0
import X7Numeric464R0
import X7Numeric465R0
import X7Numeric466R0
import X7Numeric466R1
import X7Numeric467R0
import X7Numeric468R0
import X7Numeric469R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A460_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v9 View.v19
    (fun a b ↦ (Route.aux (Shared.D460.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A460_0

namespace Signed1329.Shared.D460
theorem verified : Route.Covers 4 cells [(Raw1329.View.v9,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A460_0.sign
end Signed1329.Shared.D460
#print axioms Signed1329.Shared.D460.verified
namespace Raw1329.A461_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D461.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_7) aux0_875
end Raw1329.A461_0

namespace Signed1329.Shared.D461
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A461_0.sign
end Signed1329.Shared.D461
#print axioms Signed1329.Shared.D461.verified
namespace Raw1329.A462_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D462.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A462_0

namespace Signed1329.Shared.D462
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A462_0.sign
end Signed1329.Shared.D462
#print axioms Signed1329.Shared.D462.verified
namespace Raw1329.A463_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v4
    (fun a b ↦ (Route.aux (Shared.D463.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_21) aux0_875
end Raw1329.A463_0

namespace Signed1329.Shared.D463
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A463_0.sign
end Signed1329.Shared.D463
#print axioms Signed1329.Shared.D463.verified
namespace Raw1329.A464_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v5 View.v4
    (fun a b ↦ (Route.aux (Shared.D464.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_29) aux0_875
end Raw1329.A464_0

namespace Signed1329.Shared.D464
theorem verified : Route.Covers 1 cells [(Raw1329.View.v5,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A464_0.sign
end Signed1329.Shared.D464
#print axioms Signed1329.Shared.D464.verified
namespace Raw1329.A465_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v4
    (fun a b ↦ (Route.aux (Shared.D465.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_18) aux0_875
end Raw1329.A465_0

namespace Signed1329.Shared.D465
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A465_0.sign
end Signed1329.Shared.D465
#print axioms Signed1329.Shared.D465.verified
namespace Raw1329.A466_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v14 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask14]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v14 View.v4
    (fun a b ↦ (Route.aux (Shared.D466.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_22) aux0_875
end Raw1329.A466_0
namespace Raw1329.A466_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v25 View.v19
    (fun a b ↦ (Route.aux (Shared.D466.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_11) aux0_875
end Raw1329.A466_1

namespace Signed1329.Shared.D466
theorem verified : Route.Covers 1 cells [(Raw1329.View.v14,Raw1329.View.v4),(Raw1329.View.v25,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A466_0.sign
  · exact Raw1329.A466_1.sign
end Signed1329.Shared.D466
#print axioms Signed1329.Shared.D466.verified
namespace Raw1329.A467_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v4
    (fun a b ↦ (Route.aux (Shared.D467.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_22) aux0_875
end Raw1329.A467_0

namespace Signed1329.Shared.D467
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A467_0.sign
end Signed1329.Shared.D467
#print axioms Signed1329.Shared.D467.verified
namespace Raw1329.A468_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v4
    (fun a b ↦ (Route.aux (Shared.D468.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_20) aux0_875
end Raw1329.A468_0

namespace Signed1329.Shared.D468
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A468_0.sign
end Signed1329.Shared.D468
#print axioms Signed1329.Shared.D468.verified
namespace Raw1329.A469_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v23 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask23]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v23 View.v4
    (fun a b ↦ (Route.aux (Shared.D469.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_18) aux0_875
end Raw1329.A469_0

namespace Signed1329.Shared.D469
theorem verified : Route.Covers 1 cells [(Raw1329.View.v23,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A469_0.sign
end Signed1329.Shared.D469
#print axioms Signed1329.Shared.D469.verified
