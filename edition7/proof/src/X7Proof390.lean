import X7BookComplete
import X7Route
import X7Numeric390R0
import X7Numeric391R0
import X7Numeric392R0
import X7Numeric393R0
import X7Numeric394R0
import X7Numeric395R0
import X7Numeric396R0
import X7Numeric397R0
import X7Numeric398R0
import X7Numeric399R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A390_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v0 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask0]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v0 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask0]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D390.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_115) aux0_875
end Raw1329.A390_0

namespace Signed1329.Shared.D390
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A390_0.sign
end Signed1329.Shared.D390
#print axioms Signed1329.Shared.D390.verified
namespace Raw1329.A391_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v0
    (fun a b ↦ (Route.aux (Shared.D391.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_50) aux0_875
end Raw1329.A391_0

namespace Signed1329.Shared.D391
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A391_0.sign
end Signed1329.Shared.D391
#print axioms Signed1329.Shared.D391.verified
namespace Raw1329.A392_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D392.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_53) aux0_875
end Raw1329.A392_0

namespace Signed1329.Shared.D392
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A392_0.sign
end Signed1329.Shared.D392
#print axioms Signed1329.Shared.D392.verified
namespace Raw1329.A393_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D393.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_69) aux0_875
end Raw1329.A393_0

namespace Signed1329.Shared.D393
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A393_0.sign
end Signed1329.Shared.D393
#print axioms Signed1329.Shared.D393.verified
namespace Raw1329.A394_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D394.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_54) aux0_875
end Raw1329.A394_0

namespace Signed1329.Shared.D394
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A394_0.sign
end Signed1329.Shared.D394
#print axioms Signed1329.Shared.D394.verified
namespace Raw1329.A395_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D395.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_68) aux0_875
end Raw1329.A395_0

namespace Signed1329.Shared.D395
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A395_0.sign
end Signed1329.Shared.D395
#print axioms Signed1329.Shared.D395.verified
namespace Raw1329.A396_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D396.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_101) aux0_875
end Raw1329.A396_0

namespace Signed1329.Shared.D396
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A396_0.sign
end Signed1329.Shared.D396
#print axioms Signed1329.Shared.D396.verified
namespace Raw1329.A397_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D397.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_43) aux0_875
end Raw1329.A397_0

namespace Signed1329.Shared.D397
theorem verified : Route.Covers 1 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A397_0.sign
end Signed1329.Shared.D397
#print axioms Signed1329.Shared.D397.verified
namespace Raw1329.A398_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D398.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_75) aux0_875
end Raw1329.A398_0

namespace Signed1329.Shared.D398
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A398_0.sign
end Signed1329.Shared.D398
#print axioms Signed1329.Shared.D398.verified
namespace Raw1329.A399_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v8 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask8]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v8 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask8]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v8 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D399.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_80) aux0_875
end Raw1329.A399_0

namespace Signed1329.Shared.D399
theorem verified : Route.Covers 1 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A399_0.sign
end Signed1329.Shared.D399
#print axioms Signed1329.Shared.D399.verified
