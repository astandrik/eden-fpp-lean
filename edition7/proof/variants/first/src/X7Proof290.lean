import X7BookComplete
import X7Route
import X7Numeric290R0
import X7Numeric291R0
import X7Numeric292R0
import X7Numeric293R0
import X7Numeric294R0
import X7Numeric295R0
import X7Numeric296R0
import X7Numeric297R0
import X7Numeric298R0
import X7Numeric299R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A290_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D290.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_42) aux0_875
end Raw1329.A290_0

namespace Signed1329.Shared.D290
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A290_0.sign
end Signed1329.Shared.D290
#print axioms Signed1329.Shared.D290.verified
namespace Raw1329.A291_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D291.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_42) aux0_875
end Raw1329.A291_0

namespace Signed1329.Shared.D291
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A291_0.sign
end Signed1329.Shared.D291
#print axioms Signed1329.Shared.D291.verified
namespace Raw1329.A292_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D292.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_41) aux0_875
end Raw1329.A292_0

namespace Signed1329.Shared.D292
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A292_0.sign
end Signed1329.Shared.D292
#print axioms Signed1329.Shared.D292.verified
namespace Raw1329.A293_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D293.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_31) aux0_875
end Raw1329.A293_0

namespace Signed1329.Shared.D293
theorem verified : Route.Covers 9 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A293_0.sign
end Signed1329.Shared.D293
#print axioms Signed1329.Shared.D293.verified
namespace Raw1329.A294_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D294.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A294_0

namespace Signed1329.Shared.D294
theorem verified : Route.Covers 8 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A294_0.sign
end Signed1329.Shared.D294
#print axioms Signed1329.Shared.D294.verified
namespace Raw1329.A295_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D295.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_32) aux0_875
end Raw1329.A295_0

namespace Signed1329.Shared.D295
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A295_0.sign
end Signed1329.Shared.D295
#print axioms Signed1329.Shared.D295.verified
namespace Raw1329.A296_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D296.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A296_0

namespace Signed1329.Shared.D296
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A296_0.sign
end Signed1329.Shared.D296
#print axioms Signed1329.Shared.D296.verified
namespace Raw1329.A297_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v5 View.v14
    (fun a b ↦ (Route.aux (Shared.D297.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_24) aux0_875
end Raw1329.A297_0

namespace Signed1329.Shared.D297
theorem verified : Route.Covers 6 cells [(Raw1329.View.v5,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A297_0.sign
end Signed1329.Shared.D297
#print axioms Signed1329.Shared.D297.verified
namespace Raw1329.A298_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v6 View.v14
    (fun a b ↦ (Route.aux (Shared.D298.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_29) aux0_875
end Raw1329.A298_0

namespace Signed1329.Shared.D298
theorem verified : Route.Covers 6 cells [(Raw1329.View.v6,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A298_0.sign
end Signed1329.Shared.D298
#print axioms Signed1329.Shared.D298.verified
namespace Raw1329.A299_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v7 View.v14
    (fun a b ↦ (Route.aux (Shared.D299.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A299_0

namespace Signed1329.Shared.D299
theorem verified : Route.Covers 6 cells [(Raw1329.View.v7,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A299_0.sign
end Signed1329.Shared.D299
#print axioms Signed1329.Shared.D299.verified
