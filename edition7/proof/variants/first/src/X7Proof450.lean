import X7BookComplete
import X7Route
import X7Numeric450R0
import X7Numeric451R0
import X7Numeric452R0
import X7Numeric453R0
import X7Numeric454R0
import X7Numeric455R0
import X7Numeric456R0
import X7Numeric457R0
import X7Numeric458R0
import X7Numeric459R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A450_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v9 View.v19
    (fun a b ↦ (Route.aux (Shared.D450.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A450_0

namespace Signed1329.Shared.D450
theorem verified : Route.Covers 5 cells [(Raw1329.View.v9,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A450_0.sign
end Signed1329.Shared.D450
#print axioms Signed1329.Shared.D450.verified
namespace Raw1329.A451_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v19
    (fun a b ↦ (Route.aux (Shared.D451.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_7) aux0_875
end Raw1329.A451_0

namespace Signed1329.Shared.D451
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A451_0.sign
end Signed1329.Shared.D451
#print axioms Signed1329.Shared.D451.verified
namespace Raw1329.A452_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v5 View.v19
    (fun a b ↦ (Route.aux (Shared.D452.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_6) aux0_875
end Raw1329.A452_0

namespace Signed1329.Shared.D452
theorem verified : Route.Covers 4 cells [(Raw1329.View.v5,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A452_0.sign
end Signed1329.Shared.D452
#print axioms Signed1329.Shared.D452.verified
namespace Raw1329.A453_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v6 View.v19
    (fun a b ↦ (Route.aux (Shared.D453.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A453_0

namespace Signed1329.Shared.D453
theorem verified : Route.Covers 4 cells [(Raw1329.View.v6,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A453_0.sign
end Signed1329.Shared.D453
#print axioms Signed1329.Shared.D453.verified
namespace Raw1329.A454_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v7 View.v19
    (fun a b ↦ (Route.aux (Shared.D454.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A454_0

namespace Signed1329.Shared.D454
theorem verified : Route.Covers 4 cells [(Raw1329.View.v7,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A454_0.sign
end Signed1329.Shared.D454
#print axioms Signed1329.Shared.D454.verified
namespace Raw1329.A455_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v19
    (fun a b ↦ (Route.aux (Shared.D455.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A455_0

namespace Signed1329.Shared.D455
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A455_0.sign
end Signed1329.Shared.D455
#print axioms Signed1329.Shared.D455.verified
namespace Raw1329.A456_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v19
    (fun a b ↦ (Route.aux (Shared.D456.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A456_0

namespace Signed1329.Shared.D456
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A456_0.sign
end Signed1329.Shared.D456
#print axioms Signed1329.Shared.D456.verified
namespace Raw1329.A457_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v19
    (fun a b ↦ (Route.aux (Shared.D457.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_8) aux0_875
end Raw1329.A457_0

namespace Signed1329.Shared.D457
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A457_0.sign
end Signed1329.Shared.D457
#print axioms Signed1329.Shared.D457.verified
namespace Raw1329.A458_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v19
    (fun a b ↦ (Route.aux (Shared.D458.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_6) aux0_875
end Raw1329.A458_0

namespace Signed1329.Shared.D458
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A458_0.sign
end Signed1329.Shared.D458
#print axioms Signed1329.Shared.D458.verified
namespace Raw1329.A459_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v19
    (fun a b ↦ (Route.aux (Shared.D459.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_9) aux0_875
end Raw1329.A459_0

namespace Signed1329.Shared.D459
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A459_0.sign
end Signed1329.Shared.D459
#print axioms Signed1329.Shared.D459.verified
