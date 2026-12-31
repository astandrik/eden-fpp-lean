import X7BookComplete
import X7Route
import X7Numeric350R0
import X7Numeric351R0
import X7Numeric352R0
import X7Numeric353R0
import X7Numeric354R0
import X7Numeric355R0
import X7Numeric356R0
import X7Numeric357R0
import X7Numeric358R0
import X7Numeric359R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A350_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D350.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_45) aux0_875
end Raw1329.A350_0

namespace Signed1329.Shared.D350
theorem verified : Route.Covers 3 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A350_0.sign
end Signed1329.Shared.D350
#print axioms Signed1329.Shared.D350.verified
namespace Raw1329.A351_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v7 View.v1
    (fun a b ↦ (Route.aux (Shared.D351.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_47) aux0_875
end Raw1329.A351_0

namespace Signed1329.Shared.D351
theorem verified : Route.Covers 3 cells [(Raw1329.View.v7,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A351_0.sign
end Signed1329.Shared.D351
#print axioms Signed1329.Shared.D351.verified
namespace Raw1329.A352_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D352.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_49) aux0_875
end Raw1329.A352_0

namespace Signed1329.Shared.D352
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A352_0.sign
end Signed1329.Shared.D352
#print axioms Signed1329.Shared.D352.verified
namespace Raw1329.A353_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D353.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_44) aux0_875
end Raw1329.A353_0

namespace Signed1329.Shared.D353
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A353_0.sign
end Signed1329.Shared.D353
#print axioms Signed1329.Shared.D353.verified
namespace Raw1329.A354_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D354.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_41) aux0_875
end Raw1329.A354_0

namespace Signed1329.Shared.D354
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A354_0.sign
end Signed1329.Shared.D354
#print axioms Signed1329.Shared.D354.verified
namespace Raw1329.A355_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v9 View.v1
    (fun a b ↦ (Route.aux (Shared.D355.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_50) aux0_875
end Raw1329.A355_0

namespace Signed1329.Shared.D355
theorem verified : Route.Covers 3 cells [(Raw1329.View.v9,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A355_0.sign
end Signed1329.Shared.D355
#print axioms Signed1329.Shared.D355.verified
namespace Raw1329.A356_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D356.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_75) aux0_875
end Raw1329.A356_0

namespace Signed1329.Shared.D356
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A356_0.sign
end Signed1329.Shared.D356
#print axioms Signed1329.Shared.D356.verified
namespace Raw1329.A357_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v1 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask1]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v1 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask1]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D357.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_82) aux0_875
end Raw1329.A357_0

namespace Signed1329.Shared.D357
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A357_0.sign
end Signed1329.Shared.D357
#print axioms Signed1329.Shared.D357.verified
namespace Raw1329.A358_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v5 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask5]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v5 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask5]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v5 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v5 View.v1
    (fun a b ↦ (Route.aux (Shared.D358.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_106) aux0_875
end Raw1329.A358_0

namespace Signed1329.Shared.D358
theorem verified : Route.Covers 2 cells [(Raw1329.View.v5,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A358_0.sign
end Signed1329.Shared.D358
#print axioms Signed1329.Shared.D358.verified
namespace Raw1329.A359_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v6 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask6]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v6 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask6]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v6 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D359.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_98) aux0_875
end Raw1329.A359_0

namespace Signed1329.Shared.D359
theorem verified : Route.Covers 2 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A359_0.sign
end Signed1329.Shared.D359
#print axioms Signed1329.Shared.D359.verified
