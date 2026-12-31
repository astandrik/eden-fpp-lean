import X7BookComplete
import X7Route
import X7Numeric000R0
import X7Numeric001R0
import X7Numeric002R0
import X7Numeric003R0
import X7Numeric004R0
import X7Numeric005R0
import X7Numeric006R0
import X7Numeric007R0
import X7Numeric008R0
import X7Numeric009R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A0_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v1
    (fun a b ↦ (Route.aux (Shared.D0.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_61) aux0_875
end Raw1329.A0_0

namespace Signed1329.Shared.D0
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A0_0.sign
end Signed1329.Shared.D0
#print axioms Signed1329.Shared.D0.verified
namespace Raw1329.A1_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v2 View.v1
    (fun a b ↦ (Route.aux (Shared.D1.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_63) aux0_875
end Raw1329.A1_0

namespace Signed1329.Shared.D1
theorem verified : Route.Covers 12 cells [(Raw1329.View.v2,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A1_0.sign
end Signed1329.Shared.D1
#print axioms Signed1329.Shared.D1.verified
namespace Raw1329.A2_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D2.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_67) aux0_875
end Raw1329.A2_0

namespace Signed1329.Shared.D2
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A2_0.sign
end Signed1329.Shared.D2
#print axioms Signed1329.Shared.D2.verified
namespace Raw1329.A3_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D3.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_61) aux0_875
end Raw1329.A3_0

namespace Signed1329.Shared.D3
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A3_0.sign
end Signed1329.Shared.D3
#print axioms Signed1329.Shared.D3.verified
namespace Raw1329.A4_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D4.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_63) aux0_875
end Raw1329.A4_0

namespace Signed1329.Shared.D4
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A4_0.sign
end Signed1329.Shared.D4
#print axioms Signed1329.Shared.D4.verified
namespace Raw1329.A5_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D5.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_62) aux0_875
end Raw1329.A5_0

namespace Signed1329.Shared.D5
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A5_0.sign
end Signed1329.Shared.D5
#print axioms Signed1329.Shared.D5.verified
namespace Raw1329.A6_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D6.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_60) aux0_875
end Raw1329.A6_0

namespace Signed1329.Shared.D6
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A6_0.sign
end Signed1329.Shared.D6
#print axioms Signed1329.Shared.D6.verified
namespace Raw1329.A7_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D7.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A7_0

namespace Signed1329.Shared.D7
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A7_0.sign
end Signed1329.Shared.D7
#print axioms Signed1329.Shared.D7.verified
namespace Raw1329.A8_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D8.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_58) aux0_875
end Raw1329.A8_0

namespace Signed1329.Shared.D8
theorem verified : Route.Covers 6 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A8_0.sign
end Signed1329.Shared.D8
#print axioms Signed1329.Shared.D8.verified
namespace Raw1329.A9_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D9.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_60) aux0_875
end Raw1329.A9_0

namespace Signed1329.Shared.D9
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A9_0.sign
end Signed1329.Shared.D9
#print axioms Signed1329.Shared.D9.verified
