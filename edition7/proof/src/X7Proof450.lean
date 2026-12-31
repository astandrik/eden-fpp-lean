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
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D450.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_7) aux0_875
end Raw1329.A450_0

namespace Signed1329.Shared.D450
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A450_0.sign
end Signed1329.Shared.D450
#print axioms Signed1329.Shared.D450.verified
namespace Raw1329.A451_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D451.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_9) aux0_875
end Raw1329.A451_0

namespace Signed1329.Shared.D451
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A451_0.sign
end Signed1329.Shared.D451
#print axioms Signed1329.Shared.D451.verified
namespace Raw1329.A452_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D452.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_12) aux0_875
end Raw1329.A452_0

namespace Signed1329.Shared.D452
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A452_0.sign
end Signed1329.Shared.D452
#print axioms Signed1329.Shared.D452.verified
namespace Raw1329.A453_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D453.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_8) aux0_875
end Raw1329.A453_0

namespace Signed1329.Shared.D453
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A453_0.sign
end Signed1329.Shared.D453
#print axioms Signed1329.Shared.D453.verified
namespace Raw1329.A454_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D454.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_40) aux0_875
end Raw1329.A454_0

namespace Signed1329.Shared.D454
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A454_0.sign
end Signed1329.Shared.D454
#print axioms Signed1329.Shared.D454.verified
namespace Raw1329.A455_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D455.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_48) aux0_875
end Raw1329.A455_0

namespace Signed1329.Shared.D455
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A455_0.sign
end Signed1329.Shared.D455
#print axioms Signed1329.Shared.D455.verified
namespace Raw1329.A456_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D456.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_48) aux0_875
end Raw1329.A456_0

namespace Signed1329.Shared.D456
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A456_0.sign
end Signed1329.Shared.D456
#print axioms Signed1329.Shared.D456.verified
namespace Raw1329.A457_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D457.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_30) aux0_875
end Raw1329.A457_0

namespace Signed1329.Shared.D457
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A457_0.sign
end Signed1329.Shared.D457
#print axioms Signed1329.Shared.D457.verified
namespace Raw1329.A458_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v4 View.v13
    (fun a b ↦ (Route.aux (Shared.D458.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_40) aux0_875
end Raw1329.A458_0

namespace Signed1329.Shared.D458
theorem verified : Route.Covers 8 cells [(Raw1329.View.v4,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A458_0.sign
end Signed1329.Shared.D458
#print axioms Signed1329.Shared.D458.verified
namespace Raw1329.A459_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v2
    (fun a b ↦ (Route.aux (Shared.D459.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A459_0

namespace Signed1329.Shared.D459
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A459_0.sign
end Signed1329.Shared.D459
#print axioms Signed1329.Shared.D459.verified
