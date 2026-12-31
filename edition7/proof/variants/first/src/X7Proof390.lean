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
theorem aux0_875 : Segment.supported 8 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D390.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A390_0

namespace Signed1329.Shared.D390
theorem verified : Route.Covers 8 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A390_0.sign
end Signed1329.Shared.D390
#print axioms Signed1329.Shared.D390.verified
namespace Raw1329.A391_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D391.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A391_0

namespace Signed1329.Shared.D391
theorem verified : Route.Covers 8 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A391_0.sign
end Signed1329.Shared.D391
#print axioms Signed1329.Shared.D391.verified
namespace Raw1329.A392_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D392.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_44) aux0_875
end Raw1329.A392_0

namespace Signed1329.Shared.D392
theorem verified : Route.Covers 8 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A392_0.sign
end Signed1329.Shared.D392
#print axioms Signed1329.Shared.D392.verified
namespace Raw1329.A393_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D393.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_44) aux0_875
end Raw1329.A393_0

namespace Signed1329.Shared.D393
theorem verified : Route.Covers 8 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A393_0.sign
end Signed1329.Shared.D393
#print axioms Signed1329.Shared.D393.verified
namespace Raw1329.A394_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D394.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A394_0

namespace Signed1329.Shared.D394
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A394_0.sign
end Signed1329.Shared.D394
#print axioms Signed1329.Shared.D394.verified
namespace Raw1329.A395_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D395.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A395_0

namespace Signed1329.Shared.D395
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A395_0.sign
end Signed1329.Shared.D395
#print axioms Signed1329.Shared.D395.verified
namespace Raw1329.A396_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D396.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A396_0

namespace Signed1329.Shared.D396
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A396_0.sign
end Signed1329.Shared.D396
#print axioms Signed1329.Shared.D396.verified
namespace Raw1329.A397_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D397.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A397_0

namespace Signed1329.Shared.D397
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A397_0.sign
end Signed1329.Shared.D397
#print axioms Signed1329.Shared.D397.verified
namespace Raw1329.A398_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D398.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_48) aux0_875
end Raw1329.A398_0

namespace Signed1329.Shared.D398
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A398_0.sign
end Signed1329.Shared.D398
#print axioms Signed1329.Shared.D398.verified
namespace Raw1329.A399_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D399.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_41) aux0_875
end Raw1329.A399_0

namespace Signed1329.Shared.D399
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A399_0.sign
end Signed1329.Shared.D399
#print axioms Signed1329.Shared.D399.verified
