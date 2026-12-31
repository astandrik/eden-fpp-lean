import X7BookComplete
import X7Route
import X7Numeric370R0
import X7Numeric370R1
import X7Numeric371R0
import X7Numeric372R0
import X7Numeric373R0
import X7Numeric374R0
import X7Numeric375R0
import X7Numeric376R0
import X7Numeric377R0
import X7Numeric378R0
import X7Numeric379R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A370_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v17 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask17]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v17 View.v3
    (fun a b ↦ (Route.aux (Shared.D370.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_40) aux0_875
end Raw1329.A370_0
namespace Raw1329.A370_1
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v19 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask19]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v19 View.v13
    (fun a b ↦ (Route.aux (Shared.D370.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_10) aux0_875
end Raw1329.A370_1

namespace Signed1329.Shared.D370
theorem verified : Route.Covers 2 cells [(Raw1329.View.v17,Raw1329.View.v3),(Raw1329.View.v19,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A370_0.sign
  · exact Raw1329.A370_1.sign
end Signed1329.Shared.D370
#print axioms Signed1329.Shared.D370.verified
namespace Raw1329.A371_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v6 View.v13
    (fun a b ↦ (Route.aux (Shared.D371.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_41) aux0_875
end Raw1329.A371_0

namespace Signed1329.Shared.D371
theorem verified : Route.Covers 4 cells [(Raw1329.View.v6,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A371_0.sign
end Signed1329.Shared.D371
#print axioms Signed1329.Shared.D371.verified
namespace Raw1329.A372_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v13
    (fun a b ↦ (Route.aux (Shared.D372.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A372_0

namespace Signed1329.Shared.D372
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A372_0.sign
end Signed1329.Shared.D372
#print axioms Signed1329.Shared.D372.verified
namespace Raw1329.A373_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v13
    (fun a b ↦ (Route.aux (Shared.D373.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A373_0

namespace Signed1329.Shared.D373
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A373_0.sign
end Signed1329.Shared.D373
#print axioms Signed1329.Shared.D373.verified
namespace Raw1329.A374_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v7 View.v13
    (fun a b ↦ (Route.aux (Shared.D374.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_38) aux0_875
end Raw1329.A374_0

namespace Signed1329.Shared.D374
theorem verified : Route.Covers 4 cells [(Raw1329.View.v7,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A374_0.sign
end Signed1329.Shared.D374
#print axioms Signed1329.Shared.D374.verified
namespace Raw1329.A375_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v13
    (fun a b ↦ (Route.aux (Shared.D375.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_44) aux0_875
end Raw1329.A375_0

namespace Signed1329.Shared.D375
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A375_0.sign
end Signed1329.Shared.D375
#print axioms Signed1329.Shared.D375.verified
namespace Raw1329.A376_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v13
    (fun a b ↦ (Route.aux (Shared.D376.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_37) aux0_875
end Raw1329.A376_0

namespace Signed1329.Shared.D376
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A376_0.sign
end Signed1329.Shared.D376
#print axioms Signed1329.Shared.D376.verified
namespace Raw1329.A377_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v12 View.v13
    (fun a b ↦ (Route.aux (Shared.D377.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_41) aux0_875
end Raw1329.A377_0

namespace Signed1329.Shared.D377
theorem verified : Route.Covers 4 cells [(Raw1329.View.v12,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A377_0.sign
end Signed1329.Shared.D377
#print axioms Signed1329.Shared.D377.verified
namespace Raw1329.A378_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v13
    (fun a b ↦ (Route.aux (Shared.D378.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A378_0

namespace Signed1329.Shared.D378
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A378_0.sign
end Signed1329.Shared.D378
#print axioms Signed1329.Shared.D378.verified
namespace Raw1329.A379_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v13
    (fun a b ↦ (Route.aux (Shared.D379.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_42) aux0_875
end Raw1329.A379_0

namespace Signed1329.Shared.D379
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A379_0.sign
end Signed1329.Shared.D379
#print axioms Signed1329.Shared.D379.verified
