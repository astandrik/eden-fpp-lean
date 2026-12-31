import X7BookComplete
import X7Route
import X7Numeric100R0
import X7Numeric101R0
import X7Numeric102R0
import X7Numeric103R0
import X7Numeric104R0
import X7Numeric105R0
import X7Numeric106R0
import X7Numeric107R0
import X7Numeric107R1
import X7Numeric108R0
import X7Numeric109R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A100_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v8 View.v11
    (fun a b ↦ (Route.aux (Shared.D100.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_26) aux0_875
end Raw1329.A100_0

namespace Signed1329.Shared.D100
theorem verified : Route.Covers 3 cells [(Raw1329.View.v8,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A100_0.sign
end Signed1329.Shared.D100
#print axioms Signed1329.Shared.D100.verified
namespace Raw1329.A101_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v11
    (fun a b ↦ (Route.aux (Shared.D101.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_19) aux0_875
end Raw1329.A101_0

namespace Signed1329.Shared.D101
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A101_0.sign
end Signed1329.Shared.D101
#print axioms Signed1329.Shared.D101.verified
namespace Raw1329.A102_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v11
    (fun a b ↦ (Route.aux (Shared.D102.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_23) aux0_875
end Raw1329.A102_0

namespace Signed1329.Shared.D102
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A102_0.sign
end Signed1329.Shared.D102
#print axioms Signed1329.Shared.D102.verified
namespace Raw1329.A103_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v9 View.v11
    (fun a b ↦ (Route.aux (Shared.D103.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_32) aux0_875
end Raw1329.A103_0

namespace Signed1329.Shared.D103
theorem verified : Route.Covers 3 cells [(Raw1329.View.v9,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A103_0.sign
end Signed1329.Shared.D103
#print axioms Signed1329.Shared.D103.verified
namespace Raw1329.A104_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v11
    (fun a b ↦ (Route.aux (Shared.D104.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_23) aux0_875
end Raw1329.A104_0

namespace Signed1329.Shared.D104
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A104_0.sign
end Signed1329.Shared.D104
#print axioms Signed1329.Shared.D104.verified
namespace Raw1329.A105_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v6
    (fun a b ↦ (Route.aux (Shared.D105.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_38) aux0_875
end Raw1329.A105_0

namespace Signed1329.Shared.D105
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A105_0.sign
end Signed1329.Shared.D105
#print axioms Signed1329.Shared.D105.verified
namespace Raw1329.A106_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v6
    (fun a b ↦ (Route.aux (Shared.D106.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_47) aux0_875
end Raw1329.A106_0

namespace Signed1329.Shared.D106
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A106_0.sign
end Signed1329.Shared.D106
#print axioms Signed1329.Shared.D106.verified
namespace Raw1329.A107_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v10 View.v6
    (fun a b ↦ (Route.aux (Shared.D107.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_59) aux0_875
end Raw1329.A107_0
namespace Raw1329.A107_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v12 View.v11
    (fun a b ↦ (Route.aux (Shared.D107.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_34) aux0_875
end Raw1329.A107_1

namespace Signed1329.Shared.D107
theorem verified : Route.Covers 1 cells [(Raw1329.View.v10,Raw1329.View.v6),(Raw1329.View.v12,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A107_0.sign
  · exact Raw1329.A107_1.sign
end Signed1329.Shared.D107
#print axioms Signed1329.Shared.D107.verified
namespace Raw1329.A108_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v6 View.v6
    (fun a b ↦ (Route.aux (Shared.D108.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_37) aux0_875
end Raw1329.A108_0

namespace Signed1329.Shared.D108
theorem verified : Route.Covers 1 cells [(Raw1329.View.v6,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A108_0.sign
end Signed1329.Shared.D108
#print axioms Signed1329.Shared.D108.verified
namespace Raw1329.A109_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v7 View.v6
    (fun a b ↦ (Route.aux (Shared.D109.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_25) aux0_875
end Raw1329.A109_0

namespace Signed1329.Shared.D109
theorem verified : Route.Covers 1 cells [(Raw1329.View.v7,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A109_0.sign
end Signed1329.Shared.D109
#print axioms Signed1329.Shared.D109.verified
