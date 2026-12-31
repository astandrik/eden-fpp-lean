import X7BookComplete
import X7Route
import X7Numeric000R0
import X7Numeric001R0
import X7Numeric002R0
import X7Numeric003R0
import X7Numeric004R0
import X7Numeric005R0
import X7Numeric006R0
import X7Numeric007R0
import X7Numeric008R0
import X7Numeric009R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A0_0
open Signed1329
theorem aux0_109 : Segment.supported 0 View.v0 entry 0 109 :=
  Segment.checked Stone.valid0_109 _ _ (by decide) (by decide) entry (by decide) costpart0_109
    (by rw [View.mask0]; exact part0_109x0_159)
theorem aux109_109 : Segment.supported 0 View.v0 entry 109 109 :=
  Segment.checked Stone.valid109_109 _ _ (by decide) (by decide) entry (by decide) costpart109_109
    (by rw [View.mask0]; exact part109_109x0_159)
theorem aux0_218 : Segment.supported 0 View.v0 entry 0 218 :=
  Segment.join (m := 109) (n := 109) aux0_109 aux109_109
theorem aux218_109 : Segment.supported 0 View.v0 entry 218 109 :=
  Segment.checked Stone.valid218_109 _ _ (by decide) (by decide) entry (by decide) costpart218_109
    (by rw [View.mask0]; exact part218_109x0_159)
theorem aux327_110 : Segment.supported 0 View.v0 entry 327 110 :=
  Segment.checked Stone.valid327_110 _ _ (by decide) (by decide) entry (by decide) costpart327_110
    (by rw [View.mask0]; exact part327_110x0_159)
theorem aux218_219 : Segment.supported 0 View.v0 entry 218 219 :=
  Segment.join (m := 109) (n := 110) aux218_109 aux327_110
theorem aux0_437 : Segment.supported 0 View.v0 entry 0 437 :=
  Segment.join (m := 218) (n := 219) aux0_218 aux218_219
theorem aux437_109 : Segment.supported 0 View.v0 entry 437 109 :=
  Segment.checked Stone.valid437_109 _ _ (by decide) (by decide) entry (by decide) costpart437_109
    (by rw [View.mask0]; exact part437_109x0_159)
theorem aux546_110 : Segment.supported 0 View.v0 entry 546 110 :=
  Segment.checked Stone.valid546_110 _ _ (by decide) (by decide) entry (by decide) costpart546_110
    (by rw [View.mask0]; exact part546_110x0_159)
theorem aux437_219 : Segment.supported 0 View.v0 entry 437 219 :=
  Segment.join (m := 109) (n := 110) aux437_109 aux546_110
theorem aux656_109 : Segment.supported 0 View.v0 entry 656 109 :=
  Segment.checked Stone.valid656_109 _ _ (by decide) (by decide) entry (by decide) costpart656_109
    (by rw [View.mask0]; exact part656_109x0_159)
theorem aux765_110 : Segment.supported 0 View.v0 entry 765 110 :=
  Segment.checked Stone.valid765_110 _ _ (by decide) (by decide) entry (by decide) costpart765_110
    (by rw [View.mask0]; exact part765_110x0_159)
theorem aux656_219 : Segment.supported 0 View.v0 entry 656 219 :=
  Segment.join (m := 109) (n := 110) aux656_109 aux765_110
theorem aux437_438 : Segment.supported 0 View.v0 entry 437 438 :=
  Segment.join (m := 219) (n := 219) aux437_219 aux656_219
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D0.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_288) aux0_875
end Raw1329.A0_0

namespace Signed1329.Shared.D0
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A0_0.sign
end Signed1329.Shared.D0
#print axioms Signed1329.Shared.D0.verified
namespace Raw1329.A1_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v2
    (fun a b ↦ (Route.aux (Shared.D1.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_32) aux0_875
end Raw1329.A1_0

namespace Signed1329.Shared.D1
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A1_0.sign
end Signed1329.Shared.D1
#print axioms Signed1329.Shared.D1.verified
namespace Raw1329.A2_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D2.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_37) aux0_875
end Raw1329.A2_0

namespace Signed1329.Shared.D2
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A2_0.sign
end Signed1329.Shared.D2
#print axioms Signed1329.Shared.D2.verified
namespace Raw1329.A3_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D3.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_31) aux0_875
end Raw1329.A3_0

namespace Signed1329.Shared.D3
theorem verified : Route.Covers 12 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A3_0.sign
end Signed1329.Shared.D3
#print axioms Signed1329.Shared.D3.verified
namespace Raw1329.A4_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D4.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_40) aux0_875
end Raw1329.A4_0

namespace Signed1329.Shared.D4
theorem verified : Route.Covers 12 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A4_0.sign
end Signed1329.Shared.D4
#print axioms Signed1329.Shared.D4.verified
namespace Raw1329.A5_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v6 View.v5
    (fun a b ↦ (Route.aux (Shared.D5.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_27) aux0_875
end Raw1329.A5_0

namespace Signed1329.Shared.D5
theorem verified : Route.Covers 12 cells [(Raw1329.View.v6,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A5_0.sign
end Signed1329.Shared.D5
#print axioms Signed1329.Shared.D5.verified
namespace Raw1329.A6_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D6.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_45) aux0_875
end Raw1329.A6_0

namespace Signed1329.Shared.D6
theorem verified : Route.Covers 4 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A6_0.sign
end Signed1329.Shared.D6
#print axioms Signed1329.Shared.D6.verified
namespace Raw1329.A7_0
open Signed1329
theorem aux0_218 : Segment.supported 1 View.v0 entry 0 218 :=
  Segment.checked Stone.valid0_218 _ _ (by decide) (by decide) entry (by decide) costpart0_218
    (by rw [View.mask0]; exact part0_218x0_159)
theorem aux218_219 : Segment.supported 1 View.v0 entry 218 219 :=
  Segment.checked Stone.valid218_219 _ _ (by decide) (by decide) entry (by decide) costpart218_219
    (by rw [View.mask0]; exact part218_219x0_159)
theorem aux0_437 : Segment.supported 1 View.v0 entry 0 437 :=
  Segment.join (m := 218) (n := 219) aux0_218 aux218_219
theorem aux437_219 : Segment.supported 1 View.v0 entry 437 219 :=
  Segment.checked Stone.valid437_219 _ _ (by decide) (by decide) entry (by decide) costpart437_219
    (by rw [View.mask0]; exact part437_219x0_159)
theorem aux656_219 : Segment.supported 1 View.v0 entry 656 219 :=
  Segment.checked Stone.valid656_219 _ _ (by decide) (by decide) entry (by decide) costpart656_219
    (by rw [View.mask0]; exact part656_219x0_159)
theorem aux437_438 : Segment.supported 1 View.v0 entry 437 438 :=
  Segment.join (m := 219) (n := 219) aux437_219 aux656_219
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 1 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D7.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_158) aux0_875
end Raw1329.A7_0

namespace Signed1329.Shared.D7
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A7_0.sign
end Signed1329.Shared.D7
#print axioms Signed1329.Shared.D7.verified
namespace Raw1329.A8_0
open Signed1329
theorem aux0_218 : Segment.supported 0 View.v0 entry 0 218 :=
  Segment.checked Stone.valid0_218 _ _ (by decide) (by decide) entry (by decide) costpart0_218
    (by rw [View.mask0]; exact part0_218x0_159)
theorem aux218_219 : Segment.supported 0 View.v0 entry 218 219 :=
  Segment.checked Stone.valid218_219 _ _ (by decide) (by decide) entry (by decide) costpart218_219
    (by rw [View.mask0]; exact part218_219x0_159)
theorem aux0_437 : Segment.supported 0 View.v0 entry 0 437 :=
  Segment.join (m := 218) (n := 219) aux0_218 aux218_219
theorem aux437_219 : Segment.supported 0 View.v0 entry 437 219 :=
  Segment.checked Stone.valid437_219 _ _ (by decide) (by decide) entry (by decide) costpart437_219
    (by rw [View.mask0]; exact part437_219x0_159)
theorem aux656_219 : Segment.supported 0 View.v0 entry 656 219 :=
  Segment.checked Stone.valid656_219 _ _ (by decide) (by decide) entry (by decide) costpart656_219
    (by rw [View.mask0]; exact part656_219x0_159)
theorem aux437_438 : Segment.supported 0 View.v0 entry 437 438 :=
  Segment.join (m := 219) (n := 219) aux437_219 aux656_219
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D8.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_129) aux0_875
end Raw1329.A8_0

namespace Signed1329.Shared.D8
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A8_0.sign
end Signed1329.Shared.D8
#print axioms Signed1329.Shared.D8.verified
namespace Raw1329.A9_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D9.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_70) aux0_875
end Raw1329.A9_0

namespace Signed1329.Shared.D9
theorem verified : Route.Covers 0 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A9_0.sign
end Signed1329.Shared.D9
#print axioms Signed1329.Shared.D9.verified
