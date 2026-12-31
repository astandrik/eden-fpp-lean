import X7BookComplete
import X7Route
import X7Numeric320R0
import X7Numeric321R0
import X7Numeric322R0
import X7Numeric323R0
import X7Numeric324R0
import X7Numeric325R0
import X7Numeric326R0
import X7Numeric327R0
import X7Numeric328R0
import X7Numeric329R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A320_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v16
    (fun a b ↦ (Route.aux (Shared.D320.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_35) aux0_875
end Raw1329.A320_0

namespace Signed1329.Shared.D320
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A320_0.sign
end Signed1329.Shared.D320
#print axioms Signed1329.Shared.D320.verified
namespace Raw1329.A321_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v17
    (fun a b ↦ (Route.aux (Shared.D321.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_43) aux0_875
end Raw1329.A321_0

namespace Signed1329.Shared.D321
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A321_0.sign
end Signed1329.Shared.D321
#print axioms Signed1329.Shared.D321.verified
namespace Raw1329.A322_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v0
    (fun a b ↦ (Route.aux (Shared.D322.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_64) aux0_875
end Raw1329.A322_0

namespace Signed1329.Shared.D322
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A322_0.sign
end Signed1329.Shared.D322
#print axioms Signed1329.Shared.D322.verified
namespace Raw1329.A323_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v4
    (fun a b ↦ (Route.aux (Shared.D323.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_21) aux0_875
end Raw1329.A323_0

namespace Signed1329.Shared.D323
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A323_0.sign
end Signed1329.Shared.D323
#print axioms Signed1329.Shared.D323.verified
namespace Raw1329.A324_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D324.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_18) aux0_875
end Raw1329.A324_0

namespace Signed1329.Shared.D324
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A324_0.sign
end Signed1329.Shared.D324
#print axioms Signed1329.Shared.D324.verified
namespace Raw1329.A325_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D325.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_17) aux0_875
end Raw1329.A325_0

namespace Signed1329.Shared.D325
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A325_0.sign
end Signed1329.Shared.D325
#print axioms Signed1329.Shared.D325.verified
namespace Raw1329.A326_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v10 View.v4
    (fun a b ↦ (Route.aux (Shared.D326.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_8) aux0_875
end Raw1329.A326_0

namespace Signed1329.Shared.D326
theorem verified : Route.Covers 0 cells [(Raw1329.View.v10,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A326_0.sign
end Signed1329.Shared.D326
#print axioms Signed1329.Shared.D326.verified
namespace Raw1329.A327_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v3 View.v4
    (fun a b ↦ (Route.aux (Shared.D327.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_19) aux0_875
end Raw1329.A327_0

namespace Signed1329.Shared.D327
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A327_0.sign
end Signed1329.Shared.D327
#print axioms Signed1329.Shared.D327.verified
namespace Raw1329.A328_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v3 View.v4
    (fun a b ↦ (Route.aux (Shared.D328.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_36) aux0_875
end Raw1329.A328_0

namespace Signed1329.Shared.D328
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A328_0.sign
end Signed1329.Shared.D328
#print axioms Signed1329.Shared.D328.verified
namespace Raw1329.A329_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v4
    (fun a b ↦ (Route.aux (Shared.D329.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_11) aux0_875
end Raw1329.A329_0

namespace Signed1329.Shared.D329
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A329_0.sign
end Signed1329.Shared.D329
#print axioms Signed1329.Shared.D329.verified
