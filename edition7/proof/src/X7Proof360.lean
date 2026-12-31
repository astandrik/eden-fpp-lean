import X7BookComplete
import X7Route
import X7Numeric360R0
import X7Numeric361R0
import X7Numeric362R0
import X7Numeric363R0
import X7Numeric364R0
import X7Numeric364R1
import X7Numeric365R0
import X7Numeric366R0
import X7Numeric367R0
import X7Numeric368R0
import X7Numeric369R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A360_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D360.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_86) aux0_875
end Raw1329.A360_0

namespace Signed1329.Shared.D360
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A360_0.sign
end Signed1329.Shared.D360
#print axioms Signed1329.Shared.D360.verified
namespace Raw1329.A361_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v3
    (fun a b ↦ (Route.aux (Shared.D361.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_27) aux0_875
end Raw1329.A361_0

namespace Signed1329.Shared.D361
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A361_0.sign
end Signed1329.Shared.D361
#print axioms Signed1329.Shared.D361.verified
namespace Raw1329.A362_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v0 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask0]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v0 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask0]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D362.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_80) aux0_875
end Raw1329.A362_0

namespace Signed1329.Shared.D362
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A362_0.sign
end Signed1329.Shared.D362
#print axioms Signed1329.Shared.D362.verified
namespace Raw1329.A363_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v3
    (fun a b ↦ (Route.aux (Shared.D363.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_49) aux0_875
end Raw1329.A363_0

namespace Signed1329.Shared.D363
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A363_0.sign
end Signed1329.Shared.D363
#print axioms Signed1329.Shared.D363.verified
namespace Raw1329.A364_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v2 View.v3
    (fun a b ↦ (Route.aux (Shared.D364.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_42) aux0_875
end Raw1329.A364_0
namespace Raw1329.A364_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v11 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask11]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v11 View.v13
    (fun a b ↦ (Route.aux (Shared.D364.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_13) aux0_875
end Raw1329.A364_1

namespace Signed1329.Shared.D364
theorem verified : Route.Covers 1 cells [(Raw1329.View.v2,Raw1329.View.v3),(Raw1329.View.v11,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A364_0.sign
  · exact Raw1329.A364_1.sign
end Signed1329.Shared.D364
#print axioms Signed1329.Shared.D364.verified
namespace Raw1329.A365_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D365.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_35) aux0_875
end Raw1329.A365_0

namespace Signed1329.Shared.D365
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A365_0.sign
end Signed1329.Shared.D365
#print axioms Signed1329.Shared.D365.verified
namespace Raw1329.A366_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v3
    (fun a b ↦ (Route.aux (Shared.D366.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_56) aux0_875
end Raw1329.A366_0

namespace Signed1329.Shared.D366
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A366_0.sign
end Signed1329.Shared.D366
#print axioms Signed1329.Shared.D366.verified
namespace Raw1329.A367_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v12 View.v3
    (fun a b ↦ (Route.aux (Shared.D367.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_41) aux0_875
end Raw1329.A367_0

namespace Signed1329.Shared.D367
theorem verified : Route.Covers 1 cells [(Raw1329.View.v12,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A367_0.sign
end Signed1329.Shared.D367
#print axioms Signed1329.Shared.D367.verified
namespace Raw1329.A368_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v3
    (fun a b ↦ (Route.aux (Shared.D368.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_69) aux0_875
end Raw1329.A368_0

namespace Signed1329.Shared.D368
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A368_0.sign
end Signed1329.Shared.D368
#print axioms Signed1329.Shared.D368.verified
namespace Raw1329.A369_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v8 View.v3
    (fun a b ↦ (Route.aux (Shared.D369.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_34) aux0_875
end Raw1329.A369_0

namespace Signed1329.Shared.D369
theorem verified : Route.Covers 1 cells [(Raw1329.View.v8,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A369_0.sign
end Signed1329.Shared.D369
#print axioms Signed1329.Shared.D369.verified
