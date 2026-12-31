import X7BookComplete
import X7Route
import X7Numeric200R0
import X7Numeric201R0
import X7Numeric202R0
import X7Numeric203R0
import X7Numeric204R0
import X7Numeric205R0
import X7Numeric206R0
import X7Numeric207R0
import X7Numeric208R0
import X7Numeric209R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A200_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D200.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_57) aux0_875
end Raw1329.A200_0

namespace Signed1329.Shared.D200
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A200_0.sign
end Signed1329.Shared.D200
#print axioms Signed1329.Shared.D200.verified
namespace Raw1329.A201_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D201.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A201_0

namespace Signed1329.Shared.D201
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A201_0.sign
end Signed1329.Shared.D201
#print axioms Signed1329.Shared.D201.verified
namespace Raw1329.A202_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D202.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A202_0

namespace Signed1329.Shared.D202
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A202_0.sign
end Signed1329.Shared.D202
#print axioms Signed1329.Shared.D202.verified
namespace Raw1329.A203_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D203.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_72) aux0_875
end Raw1329.A203_0

namespace Signed1329.Shared.D203
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A203_0.sign
end Signed1329.Shared.D203
#print axioms Signed1329.Shared.D203.verified
namespace Raw1329.A204_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D204.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_60) aux0_875
end Raw1329.A204_0

namespace Signed1329.Shared.D204
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A204_0.sign
end Signed1329.Shared.D204
#print axioms Signed1329.Shared.D204.verified
namespace Raw1329.A205_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D205.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A205_0

namespace Signed1329.Shared.D205
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A205_0.sign
end Signed1329.Shared.D205
#print axioms Signed1329.Shared.D205.verified
namespace Raw1329.A206_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D206.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A206_0

namespace Signed1329.Shared.D206
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A206_0.sign
end Signed1329.Shared.D206
#print axioms Signed1329.Shared.D206.verified
namespace Raw1329.A207_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D207.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_19) aux0_875
end Raw1329.A207_0

namespace Signed1329.Shared.D207
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A207_0.sign
end Signed1329.Shared.D207
#print axioms Signed1329.Shared.D207.verified
namespace Raw1329.A208_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v21
    (fun a b ↦ (Route.aux (Shared.D208.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_31) aux0_875
end Raw1329.A208_0

namespace Signed1329.Shared.D208
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A208_0.sign
end Signed1329.Shared.D208
#print axioms Signed1329.Shared.D208.verified
namespace Raw1329.A209_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D209.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_62) aux0_875
end Raw1329.A209_0

namespace Signed1329.Shared.D209
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A209_0.sign
end Signed1329.Shared.D209
#print axioms Signed1329.Shared.D209.verified
