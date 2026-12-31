import X7BookComplete
import X7Route
import X7Numeric190R0
import X7Numeric191R0
import X7Numeric192R0
import X7Numeric193R0
import X7Numeric194R0
import X7Numeric195R0
import X7Numeric196R0
import X7Numeric197R0
import X7Numeric198R0
import X7Numeric199R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A190_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v16
    (fun a b ↦ (Route.aux (Shared.D190.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_39) aux0_875
end Raw1329.A190_0

namespace Signed1329.Shared.D190
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A190_0.sign
end Signed1329.Shared.D190
#print axioms Signed1329.Shared.D190.verified
namespace Raw1329.A191_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D191.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_27) aux0_875
end Raw1329.A191_0

namespace Signed1329.Shared.D191
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A191_0.sign
end Signed1329.Shared.D191
#print axioms Signed1329.Shared.D191.verified
namespace Raw1329.A192_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D192.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_40) aux0_875
end Raw1329.A192_0

namespace Signed1329.Shared.D192
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A192_0.sign
end Signed1329.Shared.D192
#print axioms Signed1329.Shared.D192.verified
namespace Raw1329.A193_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D193.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_37) aux0_875
end Raw1329.A193_0

namespace Signed1329.Shared.D193
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A193_0.sign
end Signed1329.Shared.D193
#print axioms Signed1329.Shared.D193.verified
namespace Raw1329.A194_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D194.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_38) aux0_875
end Raw1329.A194_0

namespace Signed1329.Shared.D194
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A194_0.sign
end Signed1329.Shared.D194
#print axioms Signed1329.Shared.D194.verified
namespace Raw1329.A195_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D195.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_41) aux0_875
end Raw1329.A195_0

namespace Signed1329.Shared.D195
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A195_0.sign
end Signed1329.Shared.D195
#print axioms Signed1329.Shared.D195.verified
namespace Raw1329.A196_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D196.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_76) aux0_875
end Raw1329.A196_0

namespace Signed1329.Shared.D196
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A196_0.sign
end Signed1329.Shared.D196
#print axioms Signed1329.Shared.D196.verified
namespace Raw1329.A197_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v0 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask0]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v0 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask0]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D197.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_96) aux0_875
end Raw1329.A197_0

namespace Signed1329.Shared.D197
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A197_0.sign
end Signed1329.Shared.D197
#print axioms Signed1329.Shared.D197.verified
namespace Raw1329.A198_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D198.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_61) aux0_875
end Raw1329.A198_0

namespace Signed1329.Shared.D198
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A198_0.sign
end Signed1329.Shared.D198
#print axioms Signed1329.Shared.D198.verified
namespace Raw1329.A199_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D199.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_54) aux0_875
end Raw1329.A199_0

namespace Signed1329.Shared.D199
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A199_0.sign
end Signed1329.Shared.D199
#print axioms Signed1329.Shared.D199.verified
