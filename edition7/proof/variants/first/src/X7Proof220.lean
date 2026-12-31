import X7BookComplete
import X7Route
import X7Numeric220R0
import X7Numeric221R0
import X7Numeric222R0
import X7Numeric223R0
import X7Numeric224R0
import X7Numeric225R0
import X7Numeric226R0
import X7Numeric227R0
import X7Numeric228R0
import X7Numeric229R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A220_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v22
    (fun a b ↦ (Route.aux (Shared.D220.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_23) aux0_875
end Raw1329.A220_0

namespace Signed1329.Shared.D220
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A220_0.sign
end Signed1329.Shared.D220
#print axioms Signed1329.Shared.D220.verified
namespace Raw1329.A221_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v22
    (fun a b ↦ (Route.aux (Shared.D221.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_26) aux0_875
end Raw1329.A221_0

namespace Signed1329.Shared.D221
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A221_0.sign
end Signed1329.Shared.D221
#print axioms Signed1329.Shared.D221.verified
namespace Raw1329.A222_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D222.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_20) aux0_875
end Raw1329.A222_0

namespace Signed1329.Shared.D222
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A222_0.sign
end Signed1329.Shared.D222
#print axioms Signed1329.Shared.D222.verified
namespace Raw1329.A223_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D223.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_15) aux0_875
end Raw1329.A223_0

namespace Signed1329.Shared.D223
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A223_0.sign
end Signed1329.Shared.D223
#print axioms Signed1329.Shared.D223.verified
namespace Raw1329.A224_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D224.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_17) aux0_875
end Raw1329.A224_0

namespace Signed1329.Shared.D224
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A224_0.sign
end Signed1329.Shared.D224
#print axioms Signed1329.Shared.D224.verified
namespace Raw1329.A225_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v10
    (fun a b ↦ (Route.aux (Shared.D225.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_18) aux0_875
end Raw1329.A225_0

namespace Signed1329.Shared.D225
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A225_0.sign
end Signed1329.Shared.D225
#print axioms Signed1329.Shared.D225.verified
namespace Raw1329.A226_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D226.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_32) aux0_875
end Raw1329.A226_0

namespace Signed1329.Shared.D226
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A226_0.sign
end Signed1329.Shared.D226
#print axioms Signed1329.Shared.D226.verified
namespace Raw1329.A227_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D227.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_9) aux0_875
end Raw1329.A227_0

namespace Signed1329.Shared.D227
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A227_0.sign
end Signed1329.Shared.D227
#print axioms Signed1329.Shared.D227.verified
namespace Raw1329.A228_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v8
    (fun a b ↦ (Route.aux (Shared.D228.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_31) aux0_875
end Raw1329.A228_0

namespace Signed1329.Shared.D228
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v8)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A228_0.sign
end Signed1329.Shared.D228
#print axioms Signed1329.Shared.D228.verified
namespace Raw1329.A229_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v8
    (fun a b ↦ (Route.aux (Shared.D229.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_8) aux0_875
end Raw1329.A229_0

namespace Signed1329.Shared.D229
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v8)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A229_0.sign
end Signed1329.Shared.D229
#print axioms Signed1329.Shared.D229.verified
