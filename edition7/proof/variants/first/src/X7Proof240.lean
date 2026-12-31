import X7BookComplete
import X7Route
import X7Numeric240R0
import X7Numeric241R0
import X7Numeric242R0
import X7Numeric243R0
import X7Numeric244R0
import X7Numeric245R0
import X7Numeric246R0
import X7Numeric247R0
import X7Numeric248R0
import X7Numeric249R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A240_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v6 View.v19
    (fun a b ↦ (Route.aux (Shared.D240.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A240_0

namespace Signed1329.Shared.D240
theorem verified : Route.Covers 11 cells [(Raw1329.View.v6,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A240_0.sign
end Signed1329.Shared.D240
#print axioms Signed1329.Shared.D240.verified
namespace Raw1329.A241_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v7 View.v19
    (fun a b ↦ (Route.aux (Shared.D241.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A241_0

namespace Signed1329.Shared.D241
theorem verified : Route.Covers 11 cells [(Raw1329.View.v7,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A241_0.sign
end Signed1329.Shared.D241
#print axioms Signed1329.Shared.D241.verified
namespace Raw1329.A242_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v19
    (fun a b ↦ (Route.aux (Shared.D242.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_30) aux0_875
end Raw1329.A242_0

namespace Signed1329.Shared.D242
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A242_0.sign
end Signed1329.Shared.D242
#print axioms Signed1329.Shared.D242.verified
namespace Raw1329.A243_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v19
    (fun a b ↦ (Route.aux (Shared.D243.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A243_0

namespace Signed1329.Shared.D243
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A243_0.sign
end Signed1329.Shared.D243
#print axioms Signed1329.Shared.D243.verified
namespace Raw1329.A244_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v19
    (fun a b ↦ (Route.aux (Shared.D244.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_24) aux0_875
end Raw1329.A244_0

namespace Signed1329.Shared.D244
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A244_0.sign
end Signed1329.Shared.D244
#print axioms Signed1329.Shared.D244.verified
namespace Raw1329.A245_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v9 View.v19
    (fun a b ↦ (Route.aux (Shared.D245.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A245_0

namespace Signed1329.Shared.D245
theorem verified : Route.Covers 11 cells [(Raw1329.View.v9,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A245_0.sign
end Signed1329.Shared.D245
#print axioms Signed1329.Shared.D245.verified
namespace Raw1329.A246_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D246.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_19) aux0_875
end Raw1329.A246_0

namespace Signed1329.Shared.D246
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A246_0.sign
end Signed1329.Shared.D246
#print axioms Signed1329.Shared.D246.verified
namespace Raw1329.A247_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v16 View.v19
    (fun a b ↦ (Route.aux (Shared.D247.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_23) aux0_875
end Raw1329.A247_0

namespace Signed1329.Shared.D247
theorem verified : Route.Covers 9 cells [(Raw1329.View.v16,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A247_0.sign
end Signed1329.Shared.D247
#print axioms Signed1329.Shared.D247.verified
namespace Raw1329.A248_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D248.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_17) aux0_875
end Raw1329.A248_0

namespace Signed1329.Shared.D248
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A248_0.sign
end Signed1329.Shared.D248
#print axioms Signed1329.Shared.D248.verified
namespace Raw1329.A249_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D249.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_25) aux0_875
end Raw1329.A249_0

namespace Signed1329.Shared.D249
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A249_0.sign
end Signed1329.Shared.D249
#print axioms Signed1329.Shared.D249.verified
