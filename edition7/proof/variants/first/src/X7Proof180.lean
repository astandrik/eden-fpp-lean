import X7BookComplete
import X7Route
import X7Numeric180R0
import X7Numeric181R0
import X7Numeric182R0
import X7Numeric183R0
import X7Numeric184R0
import X7Numeric185R0
import X7Numeric186R0
import X7Numeric187R0
import X7Numeric188R0
import X7Numeric189R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A180_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v6 View.v17
    (fun a b ↦ (Route.aux (Shared.D180.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A180_0

namespace Signed1329.Shared.D180
theorem verified : Route.Covers 4 cells [(Raw1329.View.v6,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A180_0.sign
end Signed1329.Shared.D180
#print axioms Signed1329.Shared.D180.verified
namespace Raw1329.A181_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D181.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_41) aux0_875
end Raw1329.A181_0

namespace Signed1329.Shared.D181
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A181_0.sign
end Signed1329.Shared.D181
#print axioms Signed1329.Shared.D181.verified
namespace Raw1329.A182_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D182.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_44) aux0_875
end Raw1329.A182_0

namespace Signed1329.Shared.D182
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A182_0.sign
end Signed1329.Shared.D182
#print axioms Signed1329.Shared.D182.verified
namespace Raw1329.A183_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v17
    (fun a b ↦ (Route.aux (Shared.D183.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A183_0

namespace Signed1329.Shared.D183
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A183_0.sign
end Signed1329.Shared.D183
#print axioms Signed1329.Shared.D183.verified
namespace Raw1329.A184_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D184.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A184_0

namespace Signed1329.Shared.D184
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A184_0.sign
end Signed1329.Shared.D184
#print axioms Signed1329.Shared.D184.verified
namespace Raw1329.A185_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D185.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_45) aux0_875
end Raw1329.A185_0

namespace Signed1329.Shared.D185
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A185_0.sign
end Signed1329.Shared.D185
#print axioms Signed1329.Shared.D185.verified
namespace Raw1329.A186_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D186.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_58) aux0_875
end Raw1329.A186_0

namespace Signed1329.Shared.D186
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A186_0.sign
end Signed1329.Shared.D186
#print axioms Signed1329.Shared.D186.verified
namespace Raw1329.A187_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D187.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_44) aux0_875
end Raw1329.A187_0

namespace Signed1329.Shared.D187
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A187_0.sign
end Signed1329.Shared.D187
#print axioms Signed1329.Shared.D187.verified
namespace Raw1329.A188_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D188.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_47) aux0_875
end Raw1329.A188_0

namespace Signed1329.Shared.D188
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A188_0.sign
end Signed1329.Shared.D188
#print axioms Signed1329.Shared.D188.verified
namespace Raw1329.A189_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D189.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_33) aux0_875
end Raw1329.A189_0

namespace Signed1329.Shared.D189
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A189_0.sign
end Signed1329.Shared.D189
#print axioms Signed1329.Shared.D189.verified
