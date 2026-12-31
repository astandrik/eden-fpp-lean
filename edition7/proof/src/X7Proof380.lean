import X7BookComplete
import X7Route
import X7Numeric380R0
import X7Numeric381R0
import X7Numeric382R0
import X7Numeric383R0
import X7Numeric384R0
import X7Numeric385R0
import X7Numeric386R0
import X7Numeric387R0
import X7Numeric388R0
import X7Numeric389R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A380_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D380.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_39) aux0_875
end Raw1329.A380_0

namespace Signed1329.Shared.D380
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A380_0.sign
end Signed1329.Shared.D380
#print axioms Signed1329.Shared.D380.verified
namespace Raw1329.A381_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D381.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_37) aux0_875
end Raw1329.A381_0

namespace Signed1329.Shared.D381
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A381_0.sign
end Signed1329.Shared.D381
#print axioms Signed1329.Shared.D381.verified
namespace Raw1329.A382_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v4 View.v13
    (fun a b ↦ (Route.aux (Shared.D382.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_40) aux0_875
end Raw1329.A382_0

namespace Signed1329.Shared.D382
theorem verified : Route.Covers 8 cells [(Raw1329.View.v4,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A382_0.sign
end Signed1329.Shared.D382
#print axioms Signed1329.Shared.D382.verified
namespace Raw1329.A383_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v0
    (fun a b ↦ (Route.aux (Shared.D383.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_27) aux0_875
end Raw1329.A383_0

namespace Signed1329.Shared.D383
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A383_0.sign
end Signed1329.Shared.D383
#print axioms Signed1329.Shared.D383.verified
namespace Raw1329.A384_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D384.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_40) aux0_875
end Raw1329.A384_0

namespace Signed1329.Shared.D384
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A384_0.sign
end Signed1329.Shared.D384
#print axioms Signed1329.Shared.D384.verified
namespace Raw1329.A385_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D385.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_49) aux0_875
end Raw1329.A385_0

namespace Signed1329.Shared.D385
theorem verified : Route.Covers 0 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A385_0.sign
end Signed1329.Shared.D385
#print axioms Signed1329.Shared.D385.verified
namespace Raw1329.A386_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D386.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_120) aux0_875
end Raw1329.A386_0

namespace Signed1329.Shared.D386
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A386_0.sign
end Signed1329.Shared.D386
#print axioms Signed1329.Shared.D386.verified
namespace Raw1329.A387_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D387.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_12) aux0_875
end Raw1329.A387_0

namespace Signed1329.Shared.D387
theorem verified : Route.Covers 0 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A387_0.sign
end Signed1329.Shared.D387
#print axioms Signed1329.Shared.D387.verified
namespace Raw1329.A388_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D388.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_60) aux0_875
end Raw1329.A388_0

namespace Signed1329.Shared.D388
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A388_0.sign
end Signed1329.Shared.D388
#print axioms Signed1329.Shared.D388.verified
namespace Raw1329.A389_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D389.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_75) aux0_875
end Raw1329.A389_0

namespace Signed1329.Shared.D389
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A389_0.sign
end Signed1329.Shared.D389
#print axioms Signed1329.Shared.D389.verified
