import X7BookComplete
import X7Route
import X7Numeric090R0
import X7Numeric091R0
import X7Numeric092R0
import X7Numeric093R0
import X7Numeric094R0
import X7Numeric095R0
import X7Numeric096R0
import X7Numeric097R0
import X7Numeric098R0
import X7Numeric099R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A90_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v9 View.v11
    (fun a b ↦ (Route.aux (Shared.D90.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_23) aux0_875
end Raw1329.A90_0

namespace Signed1329.Shared.D90
theorem verified : Route.Covers 7 cells [(Raw1329.View.v9,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A90_0.sign
end Signed1329.Shared.D90
#print axioms Signed1329.Shared.D90.verified
namespace Raw1329.A91_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v11
    (fun a b ↦ (Route.aux (Shared.D91.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_19) aux0_875
end Raw1329.A91_0

namespace Signed1329.Shared.D91
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A91_0.sign
end Signed1329.Shared.D91
#print axioms Signed1329.Shared.D91.verified
namespace Raw1329.A92_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v11
    (fun a b ↦ (Route.aux (Shared.D92.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_19) aux0_875
end Raw1329.A92_0

namespace Signed1329.Shared.D92
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A92_0.sign
end Signed1329.Shared.D92
#print axioms Signed1329.Shared.D92.verified
namespace Raw1329.A93_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v11
    (fun a b ↦ (Route.aux (Shared.D93.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_21) aux0_875
end Raw1329.A93_0

namespace Signed1329.Shared.D93
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A93_0.sign
end Signed1329.Shared.D93
#print axioms Signed1329.Shared.D93.verified
namespace Raw1329.A94_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v11
    (fun a b ↦ (Route.aux (Shared.D94.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_18) aux0_875
end Raw1329.A94_0

namespace Signed1329.Shared.D94
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A94_0.sign
end Signed1329.Shared.D94
#print axioms Signed1329.Shared.D94.verified
namespace Raw1329.A95_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v5 View.v11
    (fun a b ↦ (Route.aux (Shared.D95.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_27) aux0_875
end Raw1329.A95_0

namespace Signed1329.Shared.D95
theorem verified : Route.Covers 3 cells [(Raw1329.View.v5,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A95_0.sign
end Signed1329.Shared.D95
#print axioms Signed1329.Shared.D95.verified
namespace Raw1329.A96_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v6 View.v11
    (fun a b ↦ (Route.aux (Shared.D96.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_23) aux0_875
end Raw1329.A96_0

namespace Signed1329.Shared.D96
theorem verified : Route.Covers 3 cells [(Raw1329.View.v6,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A96_0.sign
end Signed1329.Shared.D96
#print axioms Signed1329.Shared.D96.verified
namespace Raw1329.A97_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v7 View.v11
    (fun a b ↦ (Route.aux (Shared.D97.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_26) aux0_875
end Raw1329.A97_0

namespace Signed1329.Shared.D97
theorem verified : Route.Covers 3 cells [(Raw1329.View.v7,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A97_0.sign
end Signed1329.Shared.D97
#print axioms Signed1329.Shared.D97.verified
namespace Raw1329.A98_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v11
    (fun a b ↦ (Route.aux (Shared.D98.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_20) aux0_875
end Raw1329.A98_0

namespace Signed1329.Shared.D98
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A98_0.sign
end Signed1329.Shared.D98
#print axioms Signed1329.Shared.D98.verified
namespace Raw1329.A99_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v11
    (fun a b ↦ (Route.aux (Shared.D99.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_19) aux0_875
end Raw1329.A99_0

namespace Signed1329.Shared.D99
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A99_0.sign
end Signed1329.Shared.D99
#print axioms Signed1329.Shared.D99.verified
