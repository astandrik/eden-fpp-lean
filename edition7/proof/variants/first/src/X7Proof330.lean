import X7BookComplete
import X7Route
import X7Numeric330R0
import X7Numeric331R0
import X7Numeric332R0
import X7Numeric333R0
import X7Numeric334R0
import X7Numeric335R0
import X7Numeric336R0
import X7Numeric337R0
import X7Numeric338R0
import X7Numeric339R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A330_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D330.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_31) aux0_875
end Raw1329.A330_0

namespace Signed1329.Shared.D330
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A330_0.sign
end Signed1329.Shared.D330
#print axioms Signed1329.Shared.D330.verified
namespace Raw1329.A331_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D331.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_31) aux0_875
end Raw1329.A331_0

namespace Signed1329.Shared.D331
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A331_0.sign
end Signed1329.Shared.D331
#print axioms Signed1329.Shared.D331.verified
namespace Raw1329.A332_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D332.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_37) aux0_875
end Raw1329.A332_0

namespace Signed1329.Shared.D332
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A332_0.sign
end Signed1329.Shared.D332
#print axioms Signed1329.Shared.D332.verified
namespace Raw1329.A333_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D333.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_31) aux0_875
end Raw1329.A333_0

namespace Signed1329.Shared.D333
theorem verified : Route.Covers 6 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A333_0.sign
end Signed1329.Shared.D333
#print axioms Signed1329.Shared.D333.verified
namespace Raw1329.A334_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D334.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_31) aux0_875
end Raw1329.A334_0

namespace Signed1329.Shared.D334
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A334_0.sign
end Signed1329.Shared.D334
#print axioms Signed1329.Shared.D334.verified
namespace Raw1329.A335_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D335.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_32) aux0_875
end Raw1329.A335_0

namespace Signed1329.Shared.D335
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A335_0.sign
end Signed1329.Shared.D335
#print axioms Signed1329.Shared.D335.verified
namespace Raw1329.A336_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D336.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_32) aux0_875
end Raw1329.A336_0

namespace Signed1329.Shared.D336
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A336_0.sign
end Signed1329.Shared.D336
#print axioms Signed1329.Shared.D336.verified
namespace Raw1329.A337_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D337.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_32) aux0_875
end Raw1329.A337_0

namespace Signed1329.Shared.D337
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A337_0.sign
end Signed1329.Shared.D337
#print axioms Signed1329.Shared.D337.verified
namespace Raw1329.A338_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D338.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_36) aux0_875
end Raw1329.A338_0

namespace Signed1329.Shared.D338
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A338_0.sign
end Signed1329.Shared.D338
#print axioms Signed1329.Shared.D338.verified
namespace Raw1329.A339_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D339.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_41) aux0_875
end Raw1329.A339_0

namespace Signed1329.Shared.D339
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A339_0.sign
end Signed1329.Shared.D339
#print axioms Signed1329.Shared.D339.verified
