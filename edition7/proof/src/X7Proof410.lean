import X7BookComplete
import X7Route
import X7Numeric410R0
import X7Numeric411R0
import X7Numeric412R0
import X7Numeric413R0
import X7Numeric414R0
import X7Numeric415R0
import X7Numeric416R0
import X7Numeric417R0
import X7Numeric418R0
import X7Numeric419R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A410_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v0 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask0]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v0 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask0]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D410.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_87) aux0_875
end Raw1329.A410_0

namespace Signed1329.Shared.D410
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A410_0.sign
end Signed1329.Shared.D410
#print axioms Signed1329.Shared.D410.verified
namespace Raw1329.A411_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D411.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_76) aux0_875
end Raw1329.A411_0

namespace Signed1329.Shared.D411
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A411_0.sign
end Signed1329.Shared.D411
#print axioms Signed1329.Shared.D411.verified
namespace Raw1329.A412_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v6 View.v0
    (fun a b ↦ (Route.aux (Shared.D412.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_51) aux0_875
end Raw1329.A412_0

namespace Signed1329.Shared.D412
theorem verified : Route.Covers 3 cells [(Raw1329.View.v6,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A412_0.sign
end Signed1329.Shared.D412
#print axioms Signed1329.Shared.D412.verified
namespace Raw1329.A413_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D413.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_41) aux0_875
end Raw1329.A413_0

namespace Signed1329.Shared.D413
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A413_0.sign
end Signed1329.Shared.D413
#print axioms Signed1329.Shared.D413.verified
namespace Raw1329.A414_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D414.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_44) aux0_875
end Raw1329.A414_0

namespace Signed1329.Shared.D414
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A414_0.sign
end Signed1329.Shared.D414
#print axioms Signed1329.Shared.D414.verified
namespace Raw1329.A415_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D415.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_46) aux0_875
end Raw1329.A415_0

namespace Signed1329.Shared.D415
theorem verified : Route.Covers 3 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A415_0.sign
end Signed1329.Shared.D415
#print axioms Signed1329.Shared.D415.verified
namespace Raw1329.A416_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D416.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_44) aux0_875
end Raw1329.A416_0

namespace Signed1329.Shared.D416
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A416_0.sign
end Signed1329.Shared.D416
#print axioms Signed1329.Shared.D416.verified
namespace Raw1329.A417_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D417.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_44) aux0_875
end Raw1329.A417_0

namespace Signed1329.Shared.D417
theorem verified : Route.Covers 3 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A417_0.sign
end Signed1329.Shared.D417
#print axioms Signed1329.Shared.D417.verified
namespace Raw1329.A418_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D418.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_52) aux0_875
end Raw1329.A418_0

namespace Signed1329.Shared.D418
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A418_0.sign
end Signed1329.Shared.D418
#print axioms Signed1329.Shared.D418.verified
namespace Raw1329.A419_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D419.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_50) aux0_875
end Raw1329.A419_0

namespace Signed1329.Shared.D419
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A419_0.sign
end Signed1329.Shared.D419
#print axioms Signed1329.Shared.D419.verified
