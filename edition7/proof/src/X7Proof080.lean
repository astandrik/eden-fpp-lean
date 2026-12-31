import X7BookComplete
import X7Route
import X7Numeric080R0
import X7Numeric081R0
import X7Numeric082R0
import X7Numeric083R0
import X7Numeric084R0
import X7Numeric085R0
import X7Numeric086R0
import X7Numeric087R0
import X7Numeric088R0
import X7Numeric088R1
import X7Numeric089R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A80_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D80.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_17) aux0_875
end Raw1329.A80_0

namespace Signed1329.Shared.D80
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A80_0.sign
end Signed1329.Shared.D80
#print axioms Signed1329.Shared.D80.verified
namespace Raw1329.A81_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D81.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_21) aux0_875
end Raw1329.A81_0

namespace Signed1329.Shared.D81
theorem verified : Route.Covers 5 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A81_0.sign
end Signed1329.Shared.D81
#print axioms Signed1329.Shared.D81.verified
namespace Raw1329.A82_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D82.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_15) aux0_875
end Raw1329.A82_0

namespace Signed1329.Shared.D82
theorem verified : Route.Covers 6 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A82_0.sign
end Signed1329.Shared.D82
#print axioms Signed1329.Shared.D82.verified
namespace Raw1329.A83_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D83.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_20) aux0_875
end Raw1329.A83_0

namespace Signed1329.Shared.D83
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A83_0.sign
end Signed1329.Shared.D83
#print axioms Signed1329.Shared.D83.verified
namespace Raw1329.A84_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D84.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_18) aux0_875
end Raw1329.A84_0

namespace Signed1329.Shared.D84
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A84_0.sign
end Signed1329.Shared.D84
#print axioms Signed1329.Shared.D84.verified
namespace Raw1329.A85_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D85.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_41) aux0_875
end Raw1329.A85_0

namespace Signed1329.Shared.D85
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A85_0.sign
end Signed1329.Shared.D85
#print axioms Signed1329.Shared.D85.verified
namespace Raw1329.A86_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D86.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_12) aux0_875
end Raw1329.A86_0

namespace Signed1329.Shared.D86
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A86_0.sign
end Signed1329.Shared.D86
#print axioms Signed1329.Shared.D86.verified
namespace Raw1329.A87_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v1
    (fun a b ↦ (Route.aux (Shared.D87.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_38) aux0_875
end Raw1329.A87_0

namespace Signed1329.Shared.D87
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A87_0.sign
end Signed1329.Shared.D87
#print axioms Signed1329.Shared.D87.verified
namespace Raw1329.A88_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v2 View.v1
    (fun a b ↦ (Route.aux (Shared.D88.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_28) aux0_875
end Raw1329.A88_0
namespace Raw1329.A88_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v11 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask11]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v11 View.v16
    (fun a b ↦ (Route.aux (Shared.D88.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_11) aux0_875
end Raw1329.A88_1

namespace Signed1329.Shared.D88
theorem verified : Route.Covers 1 cells [(Raw1329.View.v2,Raw1329.View.v1),(Raw1329.View.v11,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A88_0.sign
  · exact Raw1329.A88_1.sign
end Signed1329.Shared.D88
#print axioms Signed1329.Shared.D88.verified
namespace Raw1329.A89_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D89.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_26) aux0_875
end Raw1329.A89_0

namespace Signed1329.Shared.D89
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A89_0.sign
end Signed1329.Shared.D89
#print axioms Signed1329.Shared.D89.verified
