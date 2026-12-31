import X7BookComplete
import X7Route
import X7Numeric020R0
import X7Numeric021R0
import X7Numeric022R0
import X7Numeric023R0
import X7Numeric024R0
import X7Numeric025R0
import X7Numeric026R0
import X7Numeric027R0
import X7Numeric028R0
import X7Numeric029R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A20_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D20.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_56) aux0_875
end Raw1329.A20_0

namespace Signed1329.Shared.D20
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A20_0.sign
end Signed1329.Shared.D20
#print axioms Signed1329.Shared.D20.verified
namespace Raw1329.A21_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D21.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_56) aux0_875
end Raw1329.A21_0

namespace Signed1329.Shared.D21
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A21_0.sign
end Signed1329.Shared.D21
#print axioms Signed1329.Shared.D21.verified
namespace Raw1329.A22_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D22.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_68) aux0_875
end Raw1329.A22_0

namespace Signed1329.Shared.D22
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A22_0.sign
end Signed1329.Shared.D22
#print axioms Signed1329.Shared.D22.verified
namespace Raw1329.A23_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D23.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_62) aux0_875
end Raw1329.A23_0

namespace Signed1329.Shared.D23
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A23_0.sign
end Signed1329.Shared.D23
#print axioms Signed1329.Shared.D23.verified
namespace Raw1329.A24_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D24.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_55) aux0_875
end Raw1329.A24_0

namespace Signed1329.Shared.D24
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A24_0.sign
end Signed1329.Shared.D24
#print axioms Signed1329.Shared.D24.verified
namespace Raw1329.A25_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D25.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_59) aux0_875
end Raw1329.A25_0

namespace Signed1329.Shared.D25
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A25_0.sign
end Signed1329.Shared.D25
#print axioms Signed1329.Shared.D25.verified
namespace Raw1329.A26_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v9 View.v1
    (fun a b ↦ (Route.aux (Shared.D26.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A26_0

namespace Signed1329.Shared.D26
theorem verified : Route.Covers 3 cells [(Raw1329.View.v9,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A26_0.sign
end Signed1329.Shared.D26
#print axioms Signed1329.Shared.D26.verified
namespace Raw1329.A27_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D27.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_60) aux0_875
end Raw1329.A27_0

namespace Signed1329.Shared.D27
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A27_0.sign
end Signed1329.Shared.D27
#print axioms Signed1329.Shared.D27.verified
namespace Raw1329.A28_0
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
    (fun a b ↦ (Route.aux (Shared.D28.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_97) aux0_875
end Raw1329.A28_0

namespace Signed1329.Shared.D28
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A28_0.sign
end Signed1329.Shared.D28
#print axioms Signed1329.Shared.D28.verified
namespace Raw1329.A29_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D29.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_78) aux0_875
end Raw1329.A29_0

namespace Signed1329.Shared.D29
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A29_0.sign
end Signed1329.Shared.D29
#print axioms Signed1329.Shared.D29.verified
