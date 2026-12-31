import X7BookComplete
import X7Route
import X7Numeric440R0
import X7Numeric441R0
import X7Numeric442R0
import X7Numeric443R0
import X7Numeric444R0
import X7Numeric445R0
import X7Numeric446R0
import X7Numeric447R0
import X7Numeric448R0
import X7Numeric449R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A440_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D440.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A440_0

namespace Signed1329.Shared.D440
theorem verified : Route.Covers 5 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A440_0.sign
end Signed1329.Shared.D440
#print axioms Signed1329.Shared.D440.verified
namespace Raw1329.A441_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D441.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_25) aux0_875
end Raw1329.A441_0

namespace Signed1329.Shared.D441
theorem verified : Route.Covers 6 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A441_0.sign
end Signed1329.Shared.D441
#print axioms Signed1329.Shared.D441.verified
namespace Raw1329.A442_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D442.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_27) aux0_875
end Raw1329.A442_0

namespace Signed1329.Shared.D442
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A442_0.sign
end Signed1329.Shared.D442
#print axioms Signed1329.Shared.D442.verified
namespace Raw1329.A443_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D443.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A443_0

namespace Signed1329.Shared.D443
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A443_0.sign
end Signed1329.Shared.D443
#print axioms Signed1329.Shared.D443.verified
namespace Raw1329.A444_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v7 View.v2
    (fun a b ↦ (Route.aux (Shared.D444.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A444_0

namespace Signed1329.Shared.D444
theorem verified : Route.Covers 6 cells [(Raw1329.View.v7,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A444_0.sign
end Signed1329.Shared.D444
#print axioms Signed1329.Shared.D444.verified
namespace Raw1329.A445_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D445.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_23) aux0_875
end Raw1329.A445_0

namespace Signed1329.Shared.D445
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A445_0.sign
end Signed1329.Shared.D445
#print axioms Signed1329.Shared.D445.verified
namespace Raw1329.A446_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D446.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A446_0

namespace Signed1329.Shared.D446
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A446_0.sign
end Signed1329.Shared.D446
#print axioms Signed1329.Shared.D446.verified
namespace Raw1329.A447_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v12 View.v2
    (fun a b ↦ (Route.aux (Shared.D447.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A447_0

namespace Signed1329.Shared.D447
theorem verified : Route.Covers 6 cells [(Raw1329.View.v12,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A447_0.sign
end Signed1329.Shared.D447
#print axioms Signed1329.Shared.D447.verified
namespace Raw1329.A448_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v4
    (fun a b ↦ (Route.aux (Shared.D448.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_31) aux0_875
end Raw1329.A448_0

namespace Signed1329.Shared.D448
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A448_0.sign
end Signed1329.Shared.D448
#print axioms Signed1329.Shared.D448.verified
namespace Raw1329.A449_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v4
    (fun a b ↦ (Route.aux (Shared.D449.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_21) aux0_875
end Raw1329.A449_0

namespace Signed1329.Shared.D449
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A449_0.sign
end Signed1329.Shared.D449
#print axioms Signed1329.Shared.D449.verified
