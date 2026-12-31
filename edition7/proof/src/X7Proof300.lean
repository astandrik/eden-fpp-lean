import X7BookComplete
import X7Route
import X7Numeric300R0
import X7Numeric301R0
import X7Numeric302R0
import X7Numeric303R0
import X7Numeric304R0
import X7Numeric305R0
import X7Numeric306R0
import X7Numeric307R0
import X7Numeric308R0
import X7Numeric309R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A300_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D300.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_23) aux0_875
end Raw1329.A300_0

namespace Signed1329.Shared.D300
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A300_0.sign
end Signed1329.Shared.D300
#print axioms Signed1329.Shared.D300.verified
namespace Raw1329.A301_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D301.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_27) aux0_875
end Raw1329.A301_0

namespace Signed1329.Shared.D301
theorem verified : Route.Covers 12 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A301_0.sign
end Signed1329.Shared.D301
#print axioms Signed1329.Shared.D301.verified
namespace Raw1329.A302_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D302.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_26) aux0_875
end Raw1329.A302_0

namespace Signed1329.Shared.D302
theorem verified : Route.Covers 9 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A302_0.sign
end Signed1329.Shared.D302
#print axioms Signed1329.Shared.D302.verified
namespace Raw1329.A303_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D303.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_27) aux0_875
end Raw1329.A303_0

namespace Signed1329.Shared.D303
theorem verified : Route.Covers 10 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A303_0.sign
end Signed1329.Shared.D303
#print axioms Signed1329.Shared.D303.verified
namespace Raw1329.A304_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D304.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_35) aux0_875
end Raw1329.A304_0

namespace Signed1329.Shared.D304
theorem verified : Route.Covers 12 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A304_0.sign
end Signed1329.Shared.D304
#print axioms Signed1329.Shared.D304.verified
namespace Raw1329.A305_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D305.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_31) aux0_875
end Raw1329.A305_0

namespace Signed1329.Shared.D305
theorem verified : Route.Covers 9 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A305_0.sign
end Signed1329.Shared.D305
#print axioms Signed1329.Shared.D305.verified
namespace Raw1329.A306_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D306.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_36) aux0_875
end Raw1329.A306_0

namespace Signed1329.Shared.D306
theorem verified : Route.Covers 10 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A306_0.sign
end Signed1329.Shared.D306
#print axioms Signed1329.Shared.D306.verified
namespace Raw1329.A307_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D307.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_37) aux0_875
end Raw1329.A307_0

namespace Signed1329.Shared.D307
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A307_0.sign
end Signed1329.Shared.D307
#print axioms Signed1329.Shared.D307.verified
namespace Raw1329.A308_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D308.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A308_0

namespace Signed1329.Shared.D308
theorem verified : Route.Covers 12 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A308_0.sign
end Signed1329.Shared.D308
#print axioms Signed1329.Shared.D308.verified
namespace Raw1329.A309_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v22 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask22]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v22 View.v5
    (fun a b ↦ (Route.aux (Shared.D309.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_21) aux0_875
end Raw1329.A309_0

namespace Signed1329.Shared.D309
theorem verified : Route.Covers 9 cells [(Raw1329.View.v22,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A309_0.sign
end Signed1329.Shared.D309
#print axioms Signed1329.Shared.D309.verified
