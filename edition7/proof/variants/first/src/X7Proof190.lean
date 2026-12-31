import X7BookComplete
import X7Route
import X7Numeric190R0
import X7Numeric191R0
import X7Numeric192R0
import X7Numeric193R0
import X7Numeric194R0
import X7Numeric195R0
import X7Numeric196R0
import X7Numeric196R1
import X7Numeric197R0
import X7Numeric198R0
import X7Numeric199R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A190_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D190.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_48) aux0_875
end Raw1329.A190_0

namespace Signed1329.Shared.D190
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A190_0.sign
end Signed1329.Shared.D190
#print axioms Signed1329.Shared.D190.verified
namespace Raw1329.A191_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v5 View.v3
    (fun a b ↦ (Route.aux (Shared.D191.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_47) aux0_875
end Raw1329.A191_0

namespace Signed1329.Shared.D191
theorem verified : Route.Covers 1 cells [(Raw1329.View.v5,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A191_0.sign
end Signed1329.Shared.D191
#print axioms Signed1329.Shared.D191.verified
namespace Raw1329.A192_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v3
    (fun a b ↦ (Route.aux (Shared.D192.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_62) aux0_875
end Raw1329.A192_0

namespace Signed1329.Shared.D192
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A192_0.sign
end Signed1329.Shared.D192
#print axioms Signed1329.Shared.D192.verified
namespace Raw1329.A193_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v3
    (fun a b ↦ (Route.aux (Shared.D193.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_39) aux0_875
end Raw1329.A193_0

namespace Signed1329.Shared.D193
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A193_0.sign
end Signed1329.Shared.D193
#print axioms Signed1329.Shared.D193.verified
namespace Raw1329.A194_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D194.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_39) aux0_875
end Raw1329.A194_0

namespace Signed1329.Shared.D194
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A194_0.sign
end Signed1329.Shared.D194
#print axioms Signed1329.Shared.D194.verified
namespace Raw1329.A195_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D195.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_71) aux0_875
end Raw1329.A195_0

namespace Signed1329.Shared.D195
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A195_0.sign
end Signed1329.Shared.D195
#print axioms Signed1329.Shared.D195.verified
namespace Raw1329.A196_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v19 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask19]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v19 View.v3
    (fun a b ↦ (Route.aux (Shared.D196.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_49) aux0_875
end Raw1329.A196_0
namespace Raw1329.A196_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v20 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask20]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v20 View.v17
    (fun a b ↦ (Route.aux (Shared.D196.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_15) aux0_875
end Raw1329.A196_1

namespace Signed1329.Shared.D196
theorem verified : Route.Covers 1 cells [(Raw1329.View.v19,Raw1329.View.v3),(Raw1329.View.v20,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A196_0.sign
  · exact Raw1329.A196_1.sign
end Signed1329.Shared.D196
#print axioms Signed1329.Shared.D196.verified
namespace Raw1329.A197_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D197.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_46) aux0_875
end Raw1329.A197_0

namespace Signed1329.Shared.D197
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A197_0.sign
end Signed1329.Shared.D197
#print axioms Signed1329.Shared.D197.verified
namespace Raw1329.A198_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v9 View.v3
    (fun a b ↦ (Route.aux (Shared.D198.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_46) aux0_875
end Raw1329.A198_0

namespace Signed1329.Shared.D198
theorem verified : Route.Covers 1 cells [(Raw1329.View.v9,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A198_0.sign
end Signed1329.Shared.D198
#print axioms Signed1329.Shared.D198.verified
namespace Raw1329.A199_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D199.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_66) aux0_875
end Raw1329.A199_0

namespace Signed1329.Shared.D199
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A199_0.sign
end Signed1329.Shared.D199
#print axioms Signed1329.Shared.D199.verified
