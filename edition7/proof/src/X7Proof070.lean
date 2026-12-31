import X7BookComplete
import X7Route
import X7Numeric070R0
import X7Numeric071R0
import X7Numeric072R0
import X7Numeric073R0
import X7Numeric074R0
import X7Numeric075R0
import X7Numeric076R0
import X7Numeric077R0
import X7Numeric078R0
import X7Numeric079R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A70_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v12
    (fun a b ↦ (Route.aux (Shared.D70.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask12]; exact r0_5) aux0_875
end Raw1329.A70_0

namespace Signed1329.Shared.D70
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v12)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A70_0.sign
end Signed1329.Shared.D70
#print axioms Signed1329.Shared.D70.verified
namespace Raw1329.A71_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v12
    (fun a b ↦ (Route.aux (Shared.D71.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask12]; exact r0_7) aux0_875
end Raw1329.A71_0

namespace Signed1329.Shared.D71
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v12)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A71_0.sign
end Signed1329.Shared.D71
#print axioms Signed1329.Shared.D71.verified
namespace Raw1329.A72_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D72.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_23) aux0_875
end Raw1329.A72_0

namespace Signed1329.Shared.D72
theorem verified : Route.Covers 4 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A72_0.sign
end Signed1329.Shared.D72
#print axioms Signed1329.Shared.D72.verified
namespace Raw1329.A73_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D73.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_16) aux0_875
end Raw1329.A73_0

namespace Signed1329.Shared.D73
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A73_0.sign
end Signed1329.Shared.D73
#print axioms Signed1329.Shared.D73.verified
namespace Raw1329.A74_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D74.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_18) aux0_875
end Raw1329.A74_0

namespace Signed1329.Shared.D74
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A74_0.sign
end Signed1329.Shared.D74
#print axioms Signed1329.Shared.D74.verified
namespace Raw1329.A75_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v12 View.v2
    (fun a b ↦ (Route.aux (Shared.D75.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_17) aux0_875
end Raw1329.A75_0

namespace Signed1329.Shared.D75
theorem verified : Route.Covers 4 cells [(Raw1329.View.v12,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A75_0.sign
end Signed1329.Shared.D75
#print axioms Signed1329.Shared.D75.verified
namespace Raw1329.A76_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v2
    (fun a b ↦ (Route.aux (Shared.D76.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_16) aux0_875
end Raw1329.A76_0

namespace Signed1329.Shared.D76
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A76_0.sign
end Signed1329.Shared.D76
#print axioms Signed1329.Shared.D76.verified
namespace Raw1329.A77_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D77.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_15) aux0_875
end Raw1329.A77_0

namespace Signed1329.Shared.D77
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A77_0.sign
end Signed1329.Shared.D77
#print axioms Signed1329.Shared.D77.verified
namespace Raw1329.A78_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D78.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_19) aux0_875
end Raw1329.A78_0

namespace Signed1329.Shared.D78
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A78_0.sign
end Signed1329.Shared.D78
#print axioms Signed1329.Shared.D78.verified
namespace Raw1329.A79_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D79.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_17) aux0_875
end Raw1329.A79_0

namespace Signed1329.Shared.D79
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A79_0.sign
end Signed1329.Shared.D79
#print axioms Signed1329.Shared.D79.verified
