import X7BookComplete
import X7Route
import X7Numeric120R0
import X7Numeric121R0
import X7Numeric122R0
import X7Numeric123R0
import X7Numeric124R0
import X7Numeric125R0
import X7Numeric126R0
import X7Numeric127R0
import X7Numeric128R0
import X7Numeric129R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A120_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D120.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_28) aux0_875
end Raw1329.A120_0

namespace Signed1329.Shared.D120
theorem verified : Route.Covers 12 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A120_0.sign
end Signed1329.Shared.D120
#print axioms Signed1329.Shared.D120.verified
namespace Raw1329.A121_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D121.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A121_0

namespace Signed1329.Shared.D121
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A121_0.sign
end Signed1329.Shared.D121
#print axioms Signed1329.Shared.D121.verified
namespace Raw1329.A122_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D122.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A122_0

namespace Signed1329.Shared.D122
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A122_0.sign
end Signed1329.Shared.D122
#print axioms Signed1329.Shared.D122.verified
namespace Raw1329.A123_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v5 View.v14
    (fun a b ↦ (Route.aux (Shared.D123.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A123_0

namespace Signed1329.Shared.D123
theorem verified : Route.Covers 10 cells [(Raw1329.View.v5,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A123_0.sign
end Signed1329.Shared.D123
#print axioms Signed1329.Shared.D123.verified
namespace Raw1329.A124_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v6 View.v14
    (fun a b ↦ (Route.aux (Shared.D124.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_25) aux0_875
end Raw1329.A124_0

namespace Signed1329.Shared.D124
theorem verified : Route.Covers 10 cells [(Raw1329.View.v6,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A124_0.sign
end Signed1329.Shared.D124
#print axioms Signed1329.Shared.D124.verified
namespace Raw1329.A125_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v7 View.v14
    (fun a b ↦ (Route.aux (Shared.D125.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_21) aux0_875
end Raw1329.A125_0

namespace Signed1329.Shared.D125
theorem verified : Route.Covers 10 cells [(Raw1329.View.v7,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A125_0.sign
end Signed1329.Shared.D125
#print axioms Signed1329.Shared.D125.verified
namespace Raw1329.A126_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D126.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_31) aux0_875
end Raw1329.A126_0

namespace Signed1329.Shared.D126
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A126_0.sign
end Signed1329.Shared.D126
#print axioms Signed1329.Shared.D126.verified
namespace Raw1329.A127_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D127.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_32) aux0_875
end Raw1329.A127_0

namespace Signed1329.Shared.D127
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A127_0.sign
end Signed1329.Shared.D127
#print axioms Signed1329.Shared.D127.verified
namespace Raw1329.A128_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D128.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_25) aux0_875
end Raw1329.A128_0

namespace Signed1329.Shared.D128
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A128_0.sign
end Signed1329.Shared.D128
#print axioms Signed1329.Shared.D128.verified
namespace Raw1329.A129_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D129.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_26) aux0_875
end Raw1329.A129_0

namespace Signed1329.Shared.D129
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A129_0.sign
end Signed1329.Shared.D129
#print axioms Signed1329.Shared.D129.verified
