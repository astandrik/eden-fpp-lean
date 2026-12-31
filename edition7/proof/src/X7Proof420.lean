import X7BookComplete
import X7Route
import X7Numeric420R0
import X7Numeric421R0
import X7Numeric422R0
import X7Numeric423R0
import X7Numeric424R0
import X7Numeric425R0
import X7Numeric426R0
import X7Numeric427R0
import X7Numeric428R0
import X7Numeric429R0
import X7Numeric429R1
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A420_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D420.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_40) aux0_875
end Raw1329.A420_0

namespace Signed1329.Shared.D420
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A420_0.sign
end Signed1329.Shared.D420
#print axioms Signed1329.Shared.D420.verified
namespace Raw1329.A421_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D421.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_37) aux0_875
end Raw1329.A421_0

namespace Signed1329.Shared.D421
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A421_0.sign
end Signed1329.Shared.D421
#print axioms Signed1329.Shared.D421.verified
namespace Raw1329.A422_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D422.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_42) aux0_875
end Raw1329.A422_0

namespace Signed1329.Shared.D422
theorem verified : Route.Covers 4 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A422_0.sign
end Signed1329.Shared.D422
#print axioms Signed1329.Shared.D422.verified
namespace Raw1329.A423_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D423.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_38) aux0_875
end Raw1329.A423_0

namespace Signed1329.Shared.D423
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A423_0.sign
end Signed1329.Shared.D423
#print axioms Signed1329.Shared.D423.verified
namespace Raw1329.A424_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D424.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_46) aux0_875
end Raw1329.A424_0

namespace Signed1329.Shared.D424
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A424_0.sign
end Signed1329.Shared.D424
#print axioms Signed1329.Shared.D424.verified
namespace Raw1329.A425_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D425.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_45) aux0_875
end Raw1329.A425_0

namespace Signed1329.Shared.D425
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A425_0.sign
end Signed1329.Shared.D425
#print axioms Signed1329.Shared.D425.verified
namespace Raw1329.A426_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D426.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_38) aux0_875
end Raw1329.A426_0

namespace Signed1329.Shared.D426
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A426_0.sign
end Signed1329.Shared.D426
#print axioms Signed1329.Shared.D426.verified
namespace Raw1329.A427_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D427.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_32) aux0_875
end Raw1329.A427_0

namespace Signed1329.Shared.D427
theorem verified : Route.Covers 6 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A427_0.sign
end Signed1329.Shared.D427
#print axioms Signed1329.Shared.D427.verified
namespace Raw1329.A428_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D428.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_32) aux0_875
end Raw1329.A428_0

namespace Signed1329.Shared.D428
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A428_0.sign
end Signed1329.Shared.D428
#print axioms Signed1329.Shared.D428.verified
namespace Raw1329.A429_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v2 View.v6
    (fun a b ↦ (Route.aux (Shared.D429.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_3) aux0_875
end Raw1329.A429_0
namespace Raw1329.A429_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v11 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask11]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v11 View.v2
    (fun a b ↦ (Route.aux (Shared.D429.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A429_1

namespace Signed1329.Shared.D429
theorem verified : Route.Covers 0 cells [(Raw1329.View.v2,Raw1329.View.v6),(Raw1329.View.v11,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A429_0.sign
  · exact Raw1329.A429_1.sign
end Signed1329.Shared.D429
#print axioms Signed1329.Shared.D429.verified
