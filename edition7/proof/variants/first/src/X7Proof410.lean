import X7BookComplete
import X7Route
import X7Numeric410R0
import X7Numeric411R0
import X7Numeric412R0
import X7Numeric412R1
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
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D410.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A410_0

namespace Signed1329.Shared.D410
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A410_0.sign
end Signed1329.Shared.D410
#print axioms Signed1329.Shared.D410.verified
namespace Raw1329.A411_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D411.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_30) aux0_875
end Raw1329.A411_0

namespace Signed1329.Shared.D411
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A411_0.sign
end Signed1329.Shared.D411
#print axioms Signed1329.Shared.D411.verified
namespace Raw1329.A412_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v10 View.v3
    (fun a b ↦ (Route.aux (Shared.D412.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_40) aux0_875
end Raw1329.A412_0
namespace Raw1329.A412_1
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v12 View.v17
    (fun a b ↦ (Route.aux (Shared.D412.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_10) aux0_875
end Raw1329.A412_1

namespace Signed1329.Shared.D412
theorem verified : Route.Covers 2 cells [(Raw1329.View.v10,Raw1329.View.v3),(Raw1329.View.v12,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A412_0.sign
  · exact Raw1329.A412_1.sign
end Signed1329.Shared.D412
#print axioms Signed1329.Shared.D412.verified
namespace Raw1329.A413_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v6 View.v3
    (fun a b ↦ (Route.aux (Shared.D413.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_48) aux0_875
end Raw1329.A413_0

namespace Signed1329.Shared.D413
theorem verified : Route.Covers 2 cells [(Raw1329.View.v6,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A413_0.sign
end Signed1329.Shared.D413
#print axioms Signed1329.Shared.D413.verified
namespace Raw1329.A414_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D414.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_55) aux0_875
end Raw1329.A414_0

namespace Signed1329.Shared.D414
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A414_0.sign
end Signed1329.Shared.D414
#print axioms Signed1329.Shared.D414.verified
namespace Raw1329.A415_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D415.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_48) aux0_875
end Raw1329.A415_0

namespace Signed1329.Shared.D415
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A415_0.sign
end Signed1329.Shared.D415
#print axioms Signed1329.Shared.D415.verified
namespace Raw1329.A416_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v5 View.v3
    (fun a b ↦ (Route.aux (Shared.D416.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_35) aux0_875
end Raw1329.A416_0

namespace Signed1329.Shared.D416
theorem verified : Route.Covers 1 cells [(Raw1329.View.v5,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A416_0.sign
end Signed1329.Shared.D416
#print axioms Signed1329.Shared.D416.verified
namespace Raw1329.A417_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v3
    (fun a b ↦ (Route.aux (Shared.D417.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_71) aux0_875
end Raw1329.A417_0

namespace Signed1329.Shared.D417
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A417_0.sign
end Signed1329.Shared.D417
#print axioms Signed1329.Shared.D417.verified
namespace Raw1329.A418_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v3
    (fun a b ↦ (Route.aux (Shared.D418.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_39) aux0_875
end Raw1329.A418_0

namespace Signed1329.Shared.D418
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A418_0.sign
end Signed1329.Shared.D418
#print axioms Signed1329.Shared.D418.verified
namespace Raw1329.A419_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D419.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_61) aux0_875
end Raw1329.A419_0

namespace Signed1329.Shared.D419
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A419_0.sign
end Signed1329.Shared.D419
#print axioms Signed1329.Shared.D419.verified
