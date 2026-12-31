import X7BookComplete
import X7Route
import X7Numeric050R0
import X7Numeric051R0
import X7Numeric052R0
import X7Numeric053R0
import X7Numeric054R0
import X7Numeric055R0
import X7Numeric056R0
import X7Numeric057R0
import X7Numeric058R0
import X7Numeric059R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A50_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D50.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_31) aux0_875
end Raw1329.A50_0

namespace Signed1329.Shared.D50
theorem verified : Route.Covers 8 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A50_0.sign
end Signed1329.Shared.D50
#print axioms Signed1329.Shared.D50.verified
namespace Raw1329.A51_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D51.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_57) aux0_875
end Raw1329.A51_0

namespace Signed1329.Shared.D51
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A51_0.sign
end Signed1329.Shared.D51
#print axioms Signed1329.Shared.D51.verified
namespace Raw1329.A52_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D52.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_37) aux0_875
end Raw1329.A52_0

namespace Signed1329.Shared.D52
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A52_0.sign
end Signed1329.Shared.D52
#print axioms Signed1329.Shared.D52.verified
namespace Raw1329.A53_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D53.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_44) aux0_875
end Raw1329.A53_0

namespace Signed1329.Shared.D53
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A53_0.sign
end Signed1329.Shared.D53
#print axioms Signed1329.Shared.D53.verified
namespace Raw1329.A54_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v10
    (fun a b ↦ (Route.aux (Shared.D54.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_40) aux0_875
end Raw1329.A54_0

namespace Signed1329.Shared.D54
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A54_0.sign
end Signed1329.Shared.D54
#print axioms Signed1329.Shared.D54.verified
namespace Raw1329.A55_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v10
    (fun a b ↦ (Route.aux (Shared.D55.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_38) aux0_875
end Raw1329.A55_0

namespace Signed1329.Shared.D55
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A55_0.sign
end Signed1329.Shared.D55
#print axioms Signed1329.Shared.D55.verified
namespace Raw1329.A56_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D56.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_29) aux0_875
end Raw1329.A56_0

namespace Signed1329.Shared.D56
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A56_0.sign
end Signed1329.Shared.D56
#print axioms Signed1329.Shared.D56.verified
namespace Raw1329.A57_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D57.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_36) aux0_875
end Raw1329.A57_0

namespace Signed1329.Shared.D57
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A57_0.sign
end Signed1329.Shared.D57
#print axioms Signed1329.Shared.D57.verified
namespace Raw1329.A58_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v10
    (fun a b ↦ (Route.aux (Shared.D58.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_34) aux0_875
end Raw1329.A58_0

namespace Signed1329.Shared.D58
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A58_0.sign
end Signed1329.Shared.D58
#print axioms Signed1329.Shared.D58.verified
namespace Raw1329.A59_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v3 View.v10
    (fun a b ↦ (Route.aux (Shared.D59.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask10]; exact r0_37) aux0_875
end Raw1329.A59_0

namespace Signed1329.Shared.D59
theorem verified : Route.Covers 3 cells [(Raw1329.View.v3,Raw1329.View.v10)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A59_0.sign
end Signed1329.Shared.D59
#print axioms Signed1329.Shared.D59.verified
