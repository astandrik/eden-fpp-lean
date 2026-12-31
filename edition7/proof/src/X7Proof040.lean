import X7BookComplete
import X7Route
import X7Numeric040R0
import X7Numeric041R0
import X7Numeric042R0
import X7Numeric042R1
import X7Numeric043R0
import X7Numeric044R0
import X7Numeric045R0
import X7Numeric046R0
import X7Numeric047R0
import X7Numeric048R0
import X7Numeric049R0
import X7Numeric049R1
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A40_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v7
    (fun a b ↦ (Route.aux (Shared.D40.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask7]; exact r0_7) aux0_875
end Raw1329.A40_0

namespace Signed1329.Shared.D40
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v7)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A40_0.sign
end Signed1329.Shared.D40
#print axioms Signed1329.Shared.D40.verified
namespace Raw1329.A41_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v7
    (fun a b ↦ (Route.aux (Shared.D41.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask7]; exact r0_31) aux0_875
end Raw1329.A41_0

namespace Signed1329.Shared.D41
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v7)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A41_0.sign
end Signed1329.Shared.D41
#print axioms Signed1329.Shared.D41.verified
namespace Raw1329.A42_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v13 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask13]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v13 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask13]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v13 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v13 View.v3
    (fun a b ↦ (Route.aux (Shared.D42.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_113) aux0_875
end Raw1329.A42_0
namespace Raw1329.A42_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v14 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask14]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v14 View.v13
    (fun a b ↦ (Route.aux (Shared.D42.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_29) aux0_875
end Raw1329.A42_1

namespace Signed1329.Shared.D42
theorem verified : Route.Covers 0 cells [(Raw1329.View.v13,Raw1329.View.v3),(Raw1329.View.v14,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A42_0.sign
  · exact Raw1329.A42_1.sign
end Signed1329.Shared.D42
#print axioms Signed1329.Shared.D42.verified
namespace Raw1329.A43_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v12 View.v3
    (fun a b ↦ (Route.aux (Shared.D43.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_14) aux0_875
end Raw1329.A43_0

namespace Signed1329.Shared.D43
theorem verified : Route.Covers 0 cells [(Raw1329.View.v12,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A43_0.sign
end Signed1329.Shared.D43
#print axioms Signed1329.Shared.D43.verified
namespace Raw1329.A44_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D44.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_30) aux0_875
end Raw1329.A44_0

namespace Signed1329.Shared.D44
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A44_0.sign
end Signed1329.Shared.D44
#print axioms Signed1329.Shared.D44.verified
namespace Raw1329.A45_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v3
    (fun a b ↦ (Route.aux (Shared.D45.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_29) aux0_875
end Raw1329.A45_0

namespace Signed1329.Shared.D45
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A45_0.sign
end Signed1329.Shared.D45
#print axioms Signed1329.Shared.D45.verified
namespace Raw1329.A46_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D46.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_67) aux0_875
end Raw1329.A46_0

namespace Signed1329.Shared.D46
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A46_0.sign
end Signed1329.Shared.D46
#print axioms Signed1329.Shared.D46.verified
namespace Raw1329.A47_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v3
    (fun a b ↦ (Route.aux (Shared.D47.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_47) aux0_875
end Raw1329.A47_0

namespace Signed1329.Shared.D47
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A47_0.sign
end Signed1329.Shared.D47
#print axioms Signed1329.Shared.D47.verified
namespace Raw1329.A48_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D48.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_46) aux0_875
end Raw1329.A48_0

namespace Signed1329.Shared.D48
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A48_0.sign
end Signed1329.Shared.D48
#print axioms Signed1329.Shared.D48.verified
namespace Raw1329.A49_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v5 View.v3
    (fun a b ↦ (Route.aux (Shared.D49.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_50) aux0_875
end Raw1329.A49_0
namespace Raw1329.A49_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v9 View.v13
    (fun a b ↦ (Route.aux (Shared.D49.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_15) aux0_875
end Raw1329.A49_1

namespace Signed1329.Shared.D49
theorem verified : Route.Covers 1 cells [(Raw1329.View.v5,Raw1329.View.v3),(Raw1329.View.v9,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A49_0.sign
  · exact Raw1329.A49_1.sign
end Signed1329.Shared.D49
#print axioms Signed1329.Shared.D49.verified
