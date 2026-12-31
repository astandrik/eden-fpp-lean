import X7BookComplete
import X7Route
import X7Numeric090R0
import X7Numeric091R0
import X7Numeric091R1
import X7Numeric092R0
import X7Numeric093R0
import X7Numeric094R0
import X7Numeric095R0
import X7Numeric096R0
import X7Numeric096R1
import X7Numeric097R0
import X7Numeric098R0
import X7Numeric099R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A90_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D90.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_35) aux0_875
end Raw1329.A90_0

namespace Signed1329.Shared.D90
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A90_0.sign
end Signed1329.Shared.D90
#print axioms Signed1329.Shared.D90.verified
namespace Raw1329.A91_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v17 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask17]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v17 View.v1
    (fun a b ↦ (Route.aux (Shared.D91.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_33) aux0_875
end Raw1329.A91_0
namespace Raw1329.A91_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v18 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask18]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v18 View.v16
    (fun a b ↦ (Route.aux (Shared.D91.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_25) aux0_875
end Raw1329.A91_1

namespace Signed1329.Shared.D91
theorem verified : Route.Covers 1 cells [(Raw1329.View.v17,Raw1329.View.v1),(Raw1329.View.v18,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A91_0.sign
  · exact Raw1329.A91_1.sign
end Signed1329.Shared.D91
#print axioms Signed1329.Shared.D91.verified
namespace Raw1329.A92_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D92.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_36) aux0_875
end Raw1329.A92_0

namespace Signed1329.Shared.D92
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A92_0.sign
end Signed1329.Shared.D92
#print axioms Signed1329.Shared.D92.verified
namespace Raw1329.A93_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D93.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_43) aux0_875
end Raw1329.A93_0

namespace Signed1329.Shared.D93
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A93_0.sign
end Signed1329.Shared.D93
#print axioms Signed1329.Shared.D93.verified
namespace Raw1329.A94_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v12 View.v1
    (fun a b ↦ (Route.aux (Shared.D94.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_25) aux0_875
end Raw1329.A94_0

namespace Signed1329.Shared.D94
theorem verified : Route.Covers 1 cells [(Raw1329.View.v12,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A94_0.sign
end Signed1329.Shared.D94
#print axioms Signed1329.Shared.D94.verified
namespace Raw1329.A95_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D95.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_37) aux0_875
end Raw1329.A95_0

namespace Signed1329.Shared.D95
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A95_0.sign
end Signed1329.Shared.D95
#print axioms Signed1329.Shared.D95.verified
namespace Raw1329.A96_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v17 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask17]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v17 View.v1
    (fun a b ↦ (Route.aux (Shared.D96.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_60) aux0_875
end Raw1329.A96_0
namespace Raw1329.A96_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v19 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask19]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v19 View.v16
    (fun a b ↦ (Route.aux (Shared.D96.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_35) aux0_875
end Raw1329.A96_1

namespace Signed1329.Shared.D96
theorem verified : Route.Covers 1 cells [(Raw1329.View.v17,Raw1329.View.v1),(Raw1329.View.v19,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A96_0.sign
  · exact Raw1329.A96_1.sign
end Signed1329.Shared.D96
#print axioms Signed1329.Shared.D96.verified
namespace Raw1329.A97_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v1
    (fun a b ↦ (Route.aux (Shared.D97.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_44) aux0_875
end Raw1329.A97_0

namespace Signed1329.Shared.D97
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A97_0.sign
end Signed1329.Shared.D97
#print axioms Signed1329.Shared.D97.verified
namespace Raw1329.A98_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v1
    (fun a b ↦ (Route.aux (Shared.D98.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_38) aux0_875
end Raw1329.A98_0

namespace Signed1329.Shared.D98
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A98_0.sign
end Signed1329.Shared.D98
#print axioms Signed1329.Shared.D98.verified
namespace Raw1329.A99_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v6 View.v16
    (fun a b ↦ (Route.aux (Shared.D99.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_32) aux0_875
end Raw1329.A99_0

namespace Signed1329.Shared.D99
theorem verified : Route.Covers 3 cells [(Raw1329.View.v6,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A99_0.sign
end Signed1329.Shared.D99
#print axioms Signed1329.Shared.D99.verified
