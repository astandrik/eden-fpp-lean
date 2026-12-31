import X7BookComplete
import X7Route
import X7Numeric370R0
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
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D370.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_77) aux0_875
end Raw1329.A370_0

namespace Signed1329.Shared.D370
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A370_0.sign
end Signed1329.Shared.D370
#print axioms Signed1329.Shared.D370.verified
namespace Raw1329.A371_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v1
    (fun a b ↦ (Route.aux (Shared.D371.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_43) aux0_875
end Raw1329.A371_0

namespace Signed1329.Shared.D371
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A371_0.sign
end Signed1329.Shared.D371
#print axioms Signed1329.Shared.D371.verified
namespace Raw1329.A372_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D372.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_101) aux0_875
end Raw1329.A372_0

namespace Signed1329.Shared.D372
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A372_0.sign
end Signed1329.Shared.D372
#print axioms Signed1329.Shared.D372.verified
namespace Raw1329.A373_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D373.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_68) aux0_875
end Raw1329.A373_0

namespace Signed1329.Shared.D373
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A373_0.sign
end Signed1329.Shared.D373
#print axioms Signed1329.Shared.D373.verified
namespace Raw1329.A374_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D374.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_54) aux0_875
end Raw1329.A374_0

namespace Signed1329.Shared.D374
theorem verified : Route.Covers 1 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A374_0.sign
end Signed1329.Shared.D374
#print axioms Signed1329.Shared.D374.verified
namespace Raw1329.A375_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D375.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_70) aux0_875
end Raw1329.A375_0

namespace Signed1329.Shared.D375
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A375_0.sign
end Signed1329.Shared.D375
#print axioms Signed1329.Shared.D375.verified
namespace Raw1329.A376_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D376.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_51) aux0_875
end Raw1329.A376_0

namespace Signed1329.Shared.D376
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A376_0.sign
end Signed1329.Shared.D376
#print axioms Signed1329.Shared.D376.verified
namespace Raw1329.A377_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v9 View.v1
    (fun a b ↦ (Route.aux (Shared.D377.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_50) aux0_875
end Raw1329.A377_0

namespace Signed1329.Shared.D377
theorem verified : Route.Covers 1 cells [(Raw1329.View.v9,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A377_0.sign
end Signed1329.Shared.D377
#print axioms Signed1329.Shared.D377.verified
namespace Raw1329.A378_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v1 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask1]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v1 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask1]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D378.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_117) aux0_875
end Raw1329.A378_0

namespace Signed1329.Shared.D378
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A378_0.sign
end Signed1329.Shared.D378
#print axioms Signed1329.Shared.D378.verified
namespace Raw1329.A379_0
open Signed1329
theorem aux0_109 : Segment.supported 0 View.v1 entry 0 109 :=
  Segment.checked Stone.valid0_109 _ _ (by decide) (by decide) entry (by decide) costpart0_109
    (by rw [View.mask1]; exact part0_109x0_159)
theorem aux109_109 : Segment.supported 0 View.v1 entry 109 109 :=
  Segment.checked Stone.valid109_109 _ _ (by decide) (by decide) entry (by decide) costpart109_109
    (by rw [View.mask1]; exact part109_109x0_159)
theorem aux0_218 : Segment.supported 0 View.v1 entry 0 218 :=
  Segment.join (m := 109) (n := 109) aux0_109 aux109_109
theorem aux218_109 : Segment.supported 0 View.v1 entry 218 109 :=
  Segment.checked Stone.valid218_109 _ _ (by decide) (by decide) entry (by decide) costpart218_109
    (by rw [View.mask1]; exact part218_109x0_159)
theorem aux327_110 : Segment.supported 0 View.v1 entry 327 110 :=
  Segment.checked Stone.valid327_110 _ _ (by decide) (by decide) entry (by decide) costpart327_110
    (by rw [View.mask1]; exact part327_110x0_159)
theorem aux218_219 : Segment.supported 0 View.v1 entry 218 219 :=
  Segment.join (m := 109) (n := 110) aux218_109 aux327_110
theorem aux0_437 : Segment.supported 0 View.v1 entry 0 437 :=
  Segment.join (m := 218) (n := 219) aux0_218 aux218_219
theorem aux437_109 : Segment.supported 0 View.v1 entry 437 109 :=
  Segment.checked Stone.valid437_109 _ _ (by decide) (by decide) entry (by decide) costpart437_109
    (by rw [View.mask1]; exact part437_109x0_159)
theorem aux546_110 : Segment.supported 0 View.v1 entry 546 110 :=
  Segment.checked Stone.valid546_110 _ _ (by decide) (by decide) entry (by decide) costpart546_110
    (by rw [View.mask1]; exact part546_110x0_159)
theorem aux437_219 : Segment.supported 0 View.v1 entry 437 219 :=
  Segment.join (m := 109) (n := 110) aux437_109 aux546_110
theorem aux656_109 : Segment.supported 0 View.v1 entry 656 109 :=
  Segment.checked Stone.valid656_109 _ _ (by decide) (by decide) entry (by decide) costpart656_109
    (by rw [View.mask1]; exact part656_109x0_159)
theorem aux765_110 : Segment.supported 0 View.v1 entry 765 110 :=
  Segment.checked Stone.valid765_110 _ _ (by decide) (by decide) entry (by decide) costpart765_110
    (by rw [View.mask1]; exact part765_110x0_159)
theorem aux656_219 : Segment.supported 0 View.v1 entry 656 219 :=
  Segment.join (m := 109) (n := 110) aux656_109 aux765_110
theorem aux437_438 : Segment.supported 0 View.v1 entry 437 438 :=
  Segment.join (m := 219) (n := 219) aux437_219 aux656_219
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D379.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_283) aux0_875
end Raw1329.A379_0

namespace Signed1329.Shared.D379
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A379_0.sign
end Signed1329.Shared.D379
#print axioms Signed1329.Shared.D379.verified
