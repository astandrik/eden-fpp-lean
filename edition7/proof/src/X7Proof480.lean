import X7BookComplete
import X7Route
import X7Numeric480R0
import X7Numeric481R0
import X7Numeric482R0
import X7Numeric483R0
import X7Numeric484R0
import X7Numeric485R0
import X7Numeric486R0
import X7Numeric487R0
import X7Numeric488R0
import X7Numeric489R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A480_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D480.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_32) aux0_875
end Raw1329.A480_0

namespace Signed1329.Shared.D480
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A480_0.sign
end Signed1329.Shared.D480
#print axioms Signed1329.Shared.D480.verified
namespace Raw1329.A481_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D481.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A481_0

namespace Signed1329.Shared.D481
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A481_0.sign
end Signed1329.Shared.D481
#print axioms Signed1329.Shared.D481.verified
namespace Raw1329.A482_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D482.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_52) aux0_875
end Raw1329.A482_0

namespace Signed1329.Shared.D482
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A482_0.sign
end Signed1329.Shared.D482
#print axioms Signed1329.Shared.D482.verified
namespace Raw1329.A483_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D483.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_8) aux0_875
end Raw1329.A483_0

namespace Signed1329.Shared.D483
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A483_0.sign
end Signed1329.Shared.D483
#print axioms Signed1329.Shared.D483.verified
namespace Raw1329.A484_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D484.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_7) aux0_875
end Raw1329.A484_0

namespace Signed1329.Shared.D484
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A484_0.sign
end Signed1329.Shared.D484
#print axioms Signed1329.Shared.D484.verified
namespace Raw1329.A485_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D485.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_10) aux0_875
end Raw1329.A485_0

namespace Signed1329.Shared.D485
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A485_0.sign
end Signed1329.Shared.D485
#print axioms Signed1329.Shared.D485.verified
namespace Raw1329.A486_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D486.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_31) aux0_875
end Raw1329.A486_0

namespace Signed1329.Shared.D486
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A486_0.sign
end Signed1329.Shared.D486
#print axioms Signed1329.Shared.D486.verified
namespace Raw1329.A487_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D487.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_45) aux0_875
end Raw1329.A487_0

namespace Signed1329.Shared.D487
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A487_0.sign
end Signed1329.Shared.D487
#print axioms Signed1329.Shared.D487.verified
namespace Raw1329.A488_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D488.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A488_0

namespace Signed1329.Shared.D488
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A488_0.sign
end Signed1329.Shared.D488
#print axioms Signed1329.Shared.D488.verified
namespace Raw1329.A489_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D489.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_10) aux0_875
end Raw1329.A489_0

namespace Signed1329.Shared.D489
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A489_0.sign
end Signed1329.Shared.D489
#print axioms Signed1329.Shared.D489.verified
