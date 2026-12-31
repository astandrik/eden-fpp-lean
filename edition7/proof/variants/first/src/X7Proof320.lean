import X7BookComplete
import X7Route
import X7Numeric320R0
import X7Numeric321R0
import X7Numeric322R0
import X7Numeric323R0
import X7Numeric324R0
import X7Numeric324R1
import X7Numeric325R0
import X7Numeric326R0
import X7Numeric327R0
import X7Numeric328R0
import X7Numeric329R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A320_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v7 View.v9
    (fun a b ↦ (Route.aux (Shared.D320.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_3) aux0_875
end Raw1329.A320_0

namespace Signed1329.Shared.D320
theorem verified : Route.Covers 0 cells [(Raw1329.View.v7,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A320_0.sign
end Signed1329.Shared.D320
#print axioms Signed1329.Shared.D320.verified
namespace Raw1329.A321_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v3 View.v9
    (fun a b ↦ (Route.aux (Shared.D321.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_14) aux0_875
end Raw1329.A321_0

namespace Signed1329.Shared.D321
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A321_0.sign
end Signed1329.Shared.D321
#print axioms Signed1329.Shared.D321.verified
namespace Raw1329.A322_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v23 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask23]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v23 View.v9
    (fun a b ↦ (Route.aux (Shared.D322.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_2) aux0_875
end Raw1329.A322_0

namespace Signed1329.Shared.D322
theorem verified : Route.Covers 0 cells [(Raw1329.View.v23,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A322_0.sign
end Signed1329.Shared.D322
#print axioms Signed1329.Shared.D322.verified
namespace Raw1329.A323_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v4 View.v9
    (fun a b ↦ (Route.aux (Shared.D323.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_7) aux0_875
end Raw1329.A323_0

namespace Signed1329.Shared.D323
theorem verified : Route.Covers 0 cells [(Raw1329.View.v4,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A323_0.sign
end Signed1329.Shared.D323
#print axioms Signed1329.Shared.D323.verified
namespace Raw1329.A324_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v14 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask14]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v14 View.v9
    (fun a b ↦ (Route.aux (Shared.D324.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_3) aux0_875
end Raw1329.A324_0
namespace Raw1329.A324_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v15 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask15]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v15 View.v14
    (fun a b ↦ (Route.aux (Shared.D324.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A324_1

namespace Signed1329.Shared.D324
theorem verified : Route.Covers 0 cells [(Raw1329.View.v14,Raw1329.View.v9),(Raw1329.View.v15,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A324_0.sign
  · exact Raw1329.A324_1.sign
end Signed1329.Shared.D324
#print axioms Signed1329.Shared.D324.verified
namespace Raw1329.A325_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v1
    (fun a b ↦ (Route.aux (Shared.D325.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_34) aux0_875
end Raw1329.A325_0

namespace Signed1329.Shared.D325
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A325_0.sign
end Signed1329.Shared.D325
#print axioms Signed1329.Shared.D325.verified
namespace Raw1329.A326_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v2 View.v1
    (fun a b ↦ (Route.aux (Shared.D326.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_34) aux0_875
end Raw1329.A326_0

namespace Signed1329.Shared.D326
theorem verified : Route.Covers 12 cells [(Raw1329.View.v2,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A326_0.sign
end Signed1329.Shared.D326
#print axioms Signed1329.Shared.D326.verified
namespace Raw1329.A327_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D327.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_36) aux0_875
end Raw1329.A327_0

namespace Signed1329.Shared.D327
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A327_0.sign
end Signed1329.Shared.D327
#print axioms Signed1329.Shared.D327.verified
namespace Raw1329.A328_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D328.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_36) aux0_875
end Raw1329.A328_0

namespace Signed1329.Shared.D328
theorem verified : Route.Covers 7 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A328_0.sign
end Signed1329.Shared.D328
#print axioms Signed1329.Shared.D328.verified
namespace Raw1329.A329_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D329.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_33) aux0_875
end Raw1329.A329_0

namespace Signed1329.Shared.D329
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A329_0.sign
end Signed1329.Shared.D329
#print axioms Signed1329.Shared.D329.verified
