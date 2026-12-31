import X7BookComplete
import X7Route
import X7Numeric160R0
import X7Numeric161R0
import X7Numeric162R0
import X7Numeric163R0
import X7Numeric164R0
import X7Numeric165R0
import X7Numeric166R0
import X7Numeric167R0
import X7Numeric168R0
import X7Numeric169R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A160_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v7 View.v7
    (fun a b ↦ (Route.aux (Shared.D160.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask7]; exact r0_7) aux0_875
end Raw1329.A160_0

namespace Signed1329.Shared.D160
theorem verified : Route.Covers 0 cells [(Raw1329.View.v7,Raw1329.View.v7)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A160_0.sign
end Signed1329.Shared.D160
#print axioms Signed1329.Shared.D160.verified
namespace Raw1329.A161_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D161.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A161_0

namespace Signed1329.Shared.D161
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A161_0.sign
end Signed1329.Shared.D161
#print axioms Signed1329.Shared.D161.verified
namespace Raw1329.A162_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v18 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask18]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v18 View.v17
    (fun a b ↦ (Route.aux (Shared.D162.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A162_0

namespace Signed1329.Shared.D162
theorem verified : Route.Covers 12 cells [(Raw1329.View.v18,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A162_0.sign
end Signed1329.Shared.D162
#print axioms Signed1329.Shared.D162.verified
namespace Raw1329.A163_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v16 View.v17
    (fun a b ↦ (Route.aux (Shared.D163.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A163_0

namespace Signed1329.Shared.D163
theorem verified : Route.Covers 9 cells [(Raw1329.View.v16,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A163_0.sign
end Signed1329.Shared.D163
#print axioms Signed1329.Shared.D163.verified
namespace Raw1329.A164_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D164.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_46) aux0_875
end Raw1329.A164_0

namespace Signed1329.Shared.D164
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A164_0.sign
end Signed1329.Shared.D164
#print axioms Signed1329.Shared.D164.verified
namespace Raw1329.A165_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D165.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_49) aux0_875
end Raw1329.A165_0

namespace Signed1329.Shared.D165
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A165_0.sign
end Signed1329.Shared.D165
#print axioms Signed1329.Shared.D165.verified
namespace Raw1329.A166_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v5 View.v17
    (fun a b ↦ (Route.aux (Shared.D166.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A166_0

namespace Signed1329.Shared.D166
theorem verified : Route.Covers 6 cells [(Raw1329.View.v5,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A166_0.sign
end Signed1329.Shared.D166
#print axioms Signed1329.Shared.D166.verified
namespace Raw1329.A167_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v6 View.v17
    (fun a b ↦ (Route.aux (Shared.D167.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_48) aux0_875
end Raw1329.A167_0

namespace Signed1329.Shared.D167
theorem verified : Route.Covers 6 cells [(Raw1329.View.v6,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A167_0.sign
end Signed1329.Shared.D167
#print axioms Signed1329.Shared.D167.verified
namespace Raw1329.A168_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D168.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_49) aux0_875
end Raw1329.A168_0

namespace Signed1329.Shared.D168
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A168_0.sign
end Signed1329.Shared.D168
#print axioms Signed1329.Shared.D168.verified
namespace Raw1329.A169_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D169.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_50) aux0_875
end Raw1329.A169_0

namespace Signed1329.Shared.D169
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A169_0.sign
end Signed1329.Shared.D169
#print axioms Signed1329.Shared.D169.verified
