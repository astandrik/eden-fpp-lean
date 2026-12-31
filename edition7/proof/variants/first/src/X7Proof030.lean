import X7BookComplete
import X7Route
import X7Numeric030R0
import X7Numeric031R0
import X7Numeric032R0
import X7Numeric033R0
import X7Numeric034R0
import X7Numeric035R0
import X7Numeric036R0
import X7Numeric037R0
import X7Numeric038R0
import X7Numeric039R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A30_0
open Signed1329
theorem aux0_437 : Segment.supported 2 View.v4 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask4]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 2 View.v4 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask4]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 2 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D30.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_87) aux0_875
end Raw1329.A30_0

namespace Signed1329.Shared.D30
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A30_0.sign
end Signed1329.Shared.D30
#print axioms Signed1329.Shared.D30.verified
namespace Raw1329.A31_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D31.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_71) aux0_875
end Raw1329.A31_0

namespace Signed1329.Shared.D31
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A31_0.sign
end Signed1329.Shared.D31
#print axioms Signed1329.Shared.D31.verified
namespace Raw1329.A32_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v9 View.v1
    (fun a b ↦ (Route.aux (Shared.D32.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_75) aux0_875
end Raw1329.A32_0

namespace Signed1329.Shared.D32
theorem verified : Route.Covers 2 cells [(Raw1329.View.v9,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A32_0.sign
end Signed1329.Shared.D32
#print axioms Signed1329.Shared.D32.verified
namespace Raw1329.A33_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D33.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_67) aux0_875
end Raw1329.A33_0

namespace Signed1329.Shared.D33
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A33_0.sign
end Signed1329.Shared.D33
#print axioms Signed1329.Shared.D33.verified
namespace Raw1329.A34_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v1 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask1]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v1 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask1]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D34.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_83) aux0_875
end Raw1329.A34_0

namespace Signed1329.Shared.D34
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A34_0.sign
end Signed1329.Shared.D34
#print axioms Signed1329.Shared.D34.verified
namespace Raw1329.A35_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v5 View.v1
    (fun a b ↦ (Route.aux (Shared.D35.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_66) aux0_875
end Raw1329.A35_0

namespace Signed1329.Shared.D35
theorem verified : Route.Covers 1 cells [(Raw1329.View.v5,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A35_0.sign
end Signed1329.Shared.D35
#print axioms Signed1329.Shared.D35.verified
namespace Raw1329.A36_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D36.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A36_0

namespace Signed1329.Shared.D36
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A36_0.sign
end Signed1329.Shared.D36
#print axioms Signed1329.Shared.D36.verified
namespace Raw1329.A37_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v1
    (fun a b ↦ (Route.aux (Shared.D37.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_43) aux0_875
end Raw1329.A37_0

namespace Signed1329.Shared.D37
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A37_0.sign
end Signed1329.Shared.D37
#print axioms Signed1329.Shared.D37.verified
namespace Raw1329.A38_0
open Signed1329
theorem aux0_437 : Segment.supported 1 View.v3 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask3]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 1 View.v3 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask3]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D38.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_98) aux0_875
end Raw1329.A38_0

namespace Signed1329.Shared.D38
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A38_0.sign
end Signed1329.Shared.D38
#print axioms Signed1329.Shared.D38.verified
namespace Raw1329.A39_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D39.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_72) aux0_875
end Raw1329.A39_0

namespace Signed1329.Shared.D39
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A39_0.sign
end Signed1329.Shared.D39
#print axioms Signed1329.Shared.D39.verified
