import X7BookComplete
import X7Route
import X7Numeric400R0
import X7Numeric401R0
import X7Numeric402R0
import X7Numeric403R0
import X7Numeric404R0
import X7Numeric405R0
import X7Numeric406R0
import X7Numeric407R0
import X7Numeric408R0
import X7Numeric409R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A400_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v0 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask0]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v0 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask0]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D400.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_118) aux0_875
end Raw1329.A400_0

namespace Signed1329.Shared.D400
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A400_0.sign
end Signed1329.Shared.D400
#print axioms Signed1329.Shared.D400.verified
namespace Raw1329.A401_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v6 View.v0
    (fun a b ↦ (Route.aux (Shared.D401.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_77) aux0_875
end Raw1329.A401_0

namespace Signed1329.Shared.D401
theorem verified : Route.Covers 2 cells [(Raw1329.View.v6,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A401_0.sign
end Signed1329.Shared.D401
#print axioms Signed1329.Shared.D401.verified
namespace Raw1329.A402_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v4 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask4]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v4 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask4]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D402.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_89) aux0_875
end Raw1329.A402_0

namespace Signed1329.Shared.D402
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A402_0.sign
end Signed1329.Shared.D402
#print axioms Signed1329.Shared.D402.verified
namespace Raw1329.A403_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v4 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask4]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v4 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask4]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v4 View.v0
    (fun a b ↦ (Route.aux (Shared.D403.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_86) aux0_875
end Raw1329.A403_0

namespace Signed1329.Shared.D403
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A403_0.sign
end Signed1329.Shared.D403
#print axioms Signed1329.Shared.D403.verified
namespace Raw1329.A404_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v7 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask7]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v7 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask7]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v7 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D404.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_93) aux0_875
end Raw1329.A404_0

namespace Signed1329.Shared.D404
theorem verified : Route.Covers 2 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A404_0.sign
end Signed1329.Shared.D404
#print axioms Signed1329.Shared.D404.verified
namespace Raw1329.A405_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D405.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_93) aux0_875
end Raw1329.A405_0

namespace Signed1329.Shared.D405
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A405_0.sign
end Signed1329.Shared.D405
#print axioms Signed1329.Shared.D405.verified
namespace Raw1329.A406_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D406.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_92) aux0_875
end Raw1329.A406_0

namespace Signed1329.Shared.D406
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A406_0.sign
end Signed1329.Shared.D406
#print axioms Signed1329.Shared.D406.verified
namespace Raw1329.A407_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D407.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_65) aux0_875
end Raw1329.A407_0

namespace Signed1329.Shared.D407
theorem verified : Route.Covers 2 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A407_0.sign
end Signed1329.Shared.D407
#print axioms Signed1329.Shared.D407.verified
namespace Raw1329.A408_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v1 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask1]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v1 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask1]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D408.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_97) aux0_875
end Raw1329.A408_0

namespace Signed1329.Shared.D408
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A408_0.sign
end Signed1329.Shared.D408
#print axioms Signed1329.Shared.D408.verified
namespace Raw1329.A409_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v8 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask8]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v8 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask8]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v8 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D409.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_107) aux0_875
end Raw1329.A409_0

namespace Signed1329.Shared.D409
theorem verified : Route.Covers 2 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A409_0.sign
end Signed1329.Shared.D409
#print axioms Signed1329.Shared.D409.verified
