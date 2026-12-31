import X7BookComplete
import X7Route
import X7Numeric040R0
import X7Numeric041R0
import X7Numeric042R0
import X7Numeric043R0
import X7Numeric044R0
import X7Numeric045R0
import X7Numeric046R0
import X7Numeric047R0
import X7Numeric048R0
import X7Numeric049R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A40_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D40.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_67) aux0_875
end Raw1329.A40_0

namespace Signed1329.Shared.D40
theorem verified : Route.Covers 1 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A40_0.sign
end Signed1329.Shared.D40
#print axioms Signed1329.Shared.D40.verified
namespace Raw1329.A41_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v4 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask4]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v4 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask4]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D41.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_88) aux0_875
end Raw1329.A41_0

namespace Signed1329.Shared.D41
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A41_0.sign
end Signed1329.Shared.D41
#print axioms Signed1329.Shared.D41.verified
namespace Raw1329.A42_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D42.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_53) aux0_875
end Raw1329.A42_0

namespace Signed1329.Shared.D42
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A42_0.sign
end Signed1329.Shared.D42
#print axioms Signed1329.Shared.D42.verified
namespace Raw1329.A43_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v9 View.v1
    (fun a b ↦ (Route.aux (Shared.D43.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_60) aux0_875
end Raw1329.A43_0

namespace Signed1329.Shared.D43
theorem verified : Route.Covers 1 cells [(Raw1329.View.v9,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A43_0.sign
end Signed1329.Shared.D43
#print axioms Signed1329.Shared.D43.verified
namespace Raw1329.A44_0
open Signed1329
theorem aux0_218 : Segment.supported 0 View.v1 entry 0 218 :=
  Segment.checked Stone.valid0_218 _ _ (by decide) (by decide) entry (by decide) costpart0_218
    (by rw [View.mask1]; exact part0_218x0_159)
theorem aux218_219 : Segment.supported 0 View.v1 entry 218 219 :=
  Segment.checked Stone.valid218_219 _ _ (by decide) (by decide) entry (by decide) costpart218_219
    (by rw [View.mask1]; exact part218_219x0_159)
theorem aux0_437 : Segment.supported 0 View.v1 entry 0 437 :=
  Segment.join (m := 218) (n := 219) aux0_218 aux218_219
theorem aux437_219 : Segment.supported 0 View.v1 entry 437 219 :=
  Segment.checked Stone.valid437_219 _ _ (by decide) (by decide) entry (by decide) costpart437_219
    (by rw [View.mask1]; exact part437_219x0_159)
theorem aux656_219 : Segment.supported 0 View.v1 entry 656 219 :=
  Segment.checked Stone.valid656_219 _ _ (by decide) (by decide) entry (by decide) costpart656_219
    (by rw [View.mask1]; exact part656_219x0_159)
theorem aux437_438 : Segment.supported 0 View.v1 entry 437 438 :=
  Segment.join (m := 219) (n := 219) aux437_219 aux656_219
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D44.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_129) aux0_875
end Raw1329.A44_0

namespace Signed1329.Shared.D44
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A44_0.sign
end Signed1329.Shared.D44
#print axioms Signed1329.Shared.D44.verified
namespace Raw1329.A45_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v10
    (fun a b ↦ (Route.aux (Shared.D45.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_41) aux0_875
end Raw1329.A45_0

namespace Signed1329.Shared.D45
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A45_0.sign
end Signed1329.Shared.D45
#print axioms Signed1329.Shared.D45.verified
namespace Raw1329.A46_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D46.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_38) aux0_875
end Raw1329.A46_0

namespace Signed1329.Shared.D46
theorem verified : Route.Covers 12 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A46_0.sign
end Signed1329.Shared.D46
#print axioms Signed1329.Shared.D46.verified
namespace Raw1329.A47_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D47.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_37) aux0_875
end Raw1329.A47_0

namespace Signed1329.Shared.D47
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A47_0.sign
end Signed1329.Shared.D47
#print axioms Signed1329.Shared.D47.verified
namespace Raw1329.A48_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D48.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_36) aux0_875
end Raw1329.A48_0

namespace Signed1329.Shared.D48
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A48_0.sign
end Signed1329.Shared.D48
#print axioms Signed1329.Shared.D48.verified
namespace Raw1329.A49_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D49.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_31) aux0_875
end Raw1329.A49_0

namespace Signed1329.Shared.D49
theorem verified : Route.Covers 9 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A49_0.sign
end Signed1329.Shared.D49
#print axioms Signed1329.Shared.D49.verified
