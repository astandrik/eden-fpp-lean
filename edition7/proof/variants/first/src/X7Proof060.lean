import X7BookComplete
import X7Route
import X7Numeric060R0
import X7Numeric061R0
import X7Numeric062R0
import X7Numeric063R0
import X7Numeric064R0
import X7Numeric065R0
import X7Numeric066R0
import X7Numeric067R0
import X7Numeric068R0
import X7Numeric069R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A60_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D60.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_35) aux0_875
end Raw1329.A60_0

namespace Signed1329.Shared.D60
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A60_0.sign
end Signed1329.Shared.D60
#print axioms Signed1329.Shared.D60.verified
namespace Raw1329.A61_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D61.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_40) aux0_875
end Raw1329.A61_0

namespace Signed1329.Shared.D61
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A61_0.sign
end Signed1329.Shared.D61
#print axioms Signed1329.Shared.D61.verified
namespace Raw1329.A62_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D62.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_32) aux0_875
end Raw1329.A62_0

namespace Signed1329.Shared.D62
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A62_0.sign
end Signed1329.Shared.D62
#print axioms Signed1329.Shared.D62.verified
namespace Raw1329.A63_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v3 View.v10
    (fun a b ↦ (Route.aux (Shared.D63.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_27) aux0_875
end Raw1329.A63_0

namespace Signed1329.Shared.D63
theorem verified : Route.Covers 2 cells [(Raw1329.View.v3,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A63_0.sign
end Signed1329.Shared.D63
#print axioms Signed1329.Shared.D63.verified
namespace Raw1329.A64_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D64.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_27) aux0_875
end Raw1329.A64_0

namespace Signed1329.Shared.D64
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A64_0.sign
end Signed1329.Shared.D64
#print axioms Signed1329.Shared.D64.verified
namespace Raw1329.A65_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D65.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_21) aux0_875
end Raw1329.A65_0

namespace Signed1329.Shared.D65
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A65_0.sign
end Signed1329.Shared.D65
#print axioms Signed1329.Shared.D65.verified
namespace Raw1329.A66_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v9 View.v10
    (fun a b ↦ (Route.aux (Shared.D66.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_30) aux0_875
end Raw1329.A66_0

namespace Signed1329.Shared.D66
theorem verified : Route.Covers 2 cells [(Raw1329.View.v9,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A66_0.sign
end Signed1329.Shared.D66
#print axioms Signed1329.Shared.D66.verified
namespace Raw1329.A67_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D67.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_34) aux0_875
end Raw1329.A67_0

namespace Signed1329.Shared.D67
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A67_0.sign
end Signed1329.Shared.D67
#print axioms Signed1329.Shared.D67.verified
namespace Raw1329.A68_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v5
    (fun a b ↦ (Route.aux (Shared.D68.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_63) aux0_875
end Raw1329.A68_0

namespace Signed1329.Shared.D68
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A68_0.sign
end Signed1329.Shared.D68
#print axioms Signed1329.Shared.D68.verified
namespace Raw1329.A69_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v5
    (fun a b ↦ (Route.aux (Shared.D69.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_32) aux0_875
end Raw1329.A69_0

namespace Signed1329.Shared.D69
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A69_0.sign
end Signed1329.Shared.D69
#print axioms Signed1329.Shared.D69.verified
