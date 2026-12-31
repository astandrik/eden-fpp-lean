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
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D300.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_25) aux0_875
end Raw1329.A300_0

namespace Signed1329.Shared.D300
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A300_0.sign
end Signed1329.Shared.D300
#print axioms Signed1329.Shared.D300.verified
namespace Raw1329.A301_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D301.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_25) aux0_875
end Raw1329.A301_0

namespace Signed1329.Shared.D301
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A301_0.sign
end Signed1329.Shared.D301
#print axioms Signed1329.Shared.D301.verified
namespace Raw1329.A302_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v8 View.v14
    (fun a b ↦ (Route.aux (Shared.D302.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A302_0

namespace Signed1329.Shared.D302
theorem verified : Route.Covers 6 cells [(Raw1329.View.v8,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A302_0.sign
end Signed1329.Shared.D302
#print axioms Signed1329.Shared.D302.verified
namespace Raw1329.A303_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D303.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A303_0

namespace Signed1329.Shared.D303
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A303_0.sign
end Signed1329.Shared.D303
#print axioms Signed1329.Shared.D303.verified
namespace Raw1329.A304_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D304.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_27) aux0_875
end Raw1329.A304_0

namespace Signed1329.Shared.D304
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A304_0.sign
end Signed1329.Shared.D304
#print axioms Signed1329.Shared.D304.verified
namespace Raw1329.A305_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v9 View.v14
    (fun a b ↦ (Route.aux (Shared.D305.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A305_0

namespace Signed1329.Shared.D305
theorem verified : Route.Covers 6 cells [(Raw1329.View.v9,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A305_0.sign
end Signed1329.Shared.D305
#print axioms Signed1329.Shared.D305.verified
namespace Raw1329.A306_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D306.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A306_0

namespace Signed1329.Shared.D306
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A306_0.sign
end Signed1329.Shared.D306
#print axioms Signed1329.Shared.D306.verified
namespace Raw1329.A307_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v5 View.v14
    (fun a b ↦ (Route.aux (Shared.D307.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A307_0

namespace Signed1329.Shared.D307
theorem verified : Route.Covers 5 cells [(Raw1329.View.v5,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A307_0.sign
end Signed1329.Shared.D307
#print axioms Signed1329.Shared.D307.verified
namespace Raw1329.A308_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v14
    (fun a b ↦ (Route.aux (Shared.D308.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_23) aux0_875
end Raw1329.A308_0

namespace Signed1329.Shared.D308
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A308_0.sign
end Signed1329.Shared.D308
#print axioms Signed1329.Shared.D308.verified
namespace Raw1329.A309_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D309.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_28) aux0_875
end Raw1329.A309_0

namespace Signed1329.Shared.D309
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A309_0.sign
end Signed1329.Shared.D309
#print axioms Signed1329.Shared.D309.verified
