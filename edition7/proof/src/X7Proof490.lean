import X7BookComplete
import X7Route
import X7Numeric490R0
import X7Numeric491R0
import X7Numeric492R0
import X7Numeric493R0
import X7Numeric494R0
import X7Numeric495R0
import X7Numeric496R0
import X7Numeric497R0
import X7Numeric498R0
import X7Numeric499R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A490_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D490.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_20) aux0_875
end Raw1329.A490_0

namespace Signed1329.Shared.D490
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A490_0.sign
end Signed1329.Shared.D490
#print axioms Signed1329.Shared.D490.verified
namespace Raw1329.A491_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D491.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A491_0

namespace Signed1329.Shared.D491
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A491_0.sign
end Signed1329.Shared.D491
#print axioms Signed1329.Shared.D491.verified
namespace Raw1329.A492_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D492.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A492_0

namespace Signed1329.Shared.D492
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A492_0.sign
end Signed1329.Shared.D492
#print axioms Signed1329.Shared.D492.verified
namespace Raw1329.A493_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D493.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_8) aux0_875
end Raw1329.A493_0

namespace Signed1329.Shared.D493
theorem verified : Route.Covers 10 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A493_0.sign
end Signed1329.Shared.D493
#print axioms Signed1329.Shared.D493.verified
namespace Raw1329.A494_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D494.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_9) aux0_875
end Raw1329.A494_0

namespace Signed1329.Shared.D494
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A494_0.sign
end Signed1329.Shared.D494
#print axioms Signed1329.Shared.D494.verified
namespace Raw1329.A495_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D495.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_15) aux0_875
end Raw1329.A495_0

namespace Signed1329.Shared.D495
theorem verified : Route.Covers 12 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A495_0.sign
end Signed1329.Shared.D495
#print axioms Signed1329.Shared.D495.verified
namespace Raw1329.A496_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D496.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_36) aux0_875
end Raw1329.A496_0

namespace Signed1329.Shared.D496
theorem verified : Route.Covers 9 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A496_0.sign
end Signed1329.Shared.D496
#print axioms Signed1329.Shared.D496.verified
namespace Raw1329.A497_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v22 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask22]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v22 View.v5
    (fun a b ↦ (Route.aux (Shared.D497.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_9) aux0_875
end Raw1329.A497_0

namespace Signed1329.Shared.D497
theorem verified : Route.Covers 9 cells [(Raw1329.View.v22,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A497_0.sign
end Signed1329.Shared.D497
#print axioms Signed1329.Shared.D497.verified
namespace Raw1329.A498_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v23 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask23]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v23 View.v13
    (fun a b ↦ (Route.aux (Shared.D498.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_38) aux0_875
end Raw1329.A498_0

namespace Signed1329.Shared.D498
theorem verified : Route.Covers 12 cells [(Raw1329.View.v23,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A498_0.sign
end Signed1329.Shared.D498
#print axioms Signed1329.Shared.D498.verified
namespace Raw1329.A499_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v24 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask24]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v24 View.v0
    (fun a b ↦ (Route.aux (Shared.D499.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_34) aux0_875
end Raw1329.A499_0

namespace Signed1329.Shared.D499
theorem verified : Route.Covers 12 cells [(Raw1329.View.v24,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A499_0.sign
end Signed1329.Shared.D499
#print axioms Signed1329.Shared.D499.verified
