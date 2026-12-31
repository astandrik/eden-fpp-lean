import X7BookComplete
import X7Route
import X7Numeric110R0
import X7Numeric111R0
import X7Numeric112R0
import X7Numeric112R1
import X7Numeric113R0
import X7Numeric114R0
import X7Numeric115R0
import X7Numeric115R1
import X7Numeric116R0
import X7Numeric117R0
import X7Numeric118R0
import X7Numeric119R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A110_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v6
    (fun a b ↦ (Route.aux (Shared.D110.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_43) aux0_875
end Raw1329.A110_0

namespace Signed1329.Shared.D110
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A110_0.sign
end Signed1329.Shared.D110
#print axioms Signed1329.Shared.D110.verified
namespace Raw1329.A111_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v6
    (fun a b ↦ (Route.aux (Shared.D111.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_36) aux0_875
end Raw1329.A111_0

namespace Signed1329.Shared.D111
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A111_0.sign
end Signed1329.Shared.D111
#print axioms Signed1329.Shared.D111.verified
namespace Raw1329.A112_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v10 View.v6
    (fun a b ↦ (Route.aux (Shared.D112.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_33) aux0_875
end Raw1329.A112_0
namespace Raw1329.A112_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v13 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask13]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v13 View.v11
    (fun a b ↦ (Route.aux (Shared.D112.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_25) aux0_875
end Raw1329.A112_1

namespace Signed1329.Shared.D112
theorem verified : Route.Covers 1 cells [(Raw1329.View.v10,Raw1329.View.v6),(Raw1329.View.v13,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A112_0.sign
  · exact Raw1329.A112_1.sign
end Signed1329.Shared.D112
#print axioms Signed1329.Shared.D112.verified
namespace Raw1329.A113_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v6
    (fun a b ↦ (Route.aux (Shared.D113.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_35) aux0_875
end Raw1329.A113_0

namespace Signed1329.Shared.D113
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A113_0.sign
end Signed1329.Shared.D113
#print axioms Signed1329.Shared.D113.verified
namespace Raw1329.A114_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v6
    (fun a b ↦ (Route.aux (Shared.D114.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_26) aux0_875
end Raw1329.A114_0

namespace Signed1329.Shared.D114
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A114_0.sign
end Signed1329.Shared.D114
#print axioms Signed1329.Shared.D114.verified
namespace Raw1329.A115_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v14 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask14]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v14 View.v6
    (fun a b ↦ (Route.aux (Shared.D115.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_28) aux0_875
end Raw1329.A115_0
namespace Raw1329.A115_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v15 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask15]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v15 View.v11
    (fun a b ↦ (Route.aux (Shared.D115.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask11]; exact r0_11) aux0_875
end Raw1329.A115_1

namespace Signed1329.Shared.D115
theorem verified : Route.Covers 1 cells [(Raw1329.View.v14,Raw1329.View.v6),(Raw1329.View.v15,Raw1329.View.v11)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A115_0.sign
  · exact Raw1329.A115_1.sign
end Signed1329.Shared.D115
#print axioms Signed1329.Shared.D115.verified
namespace Raw1329.A116_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v6
    (fun a b ↦ (Route.aux (Shared.D116.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_38) aux0_875
end Raw1329.A116_0

namespace Signed1329.Shared.D116
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A116_0.sign
end Signed1329.Shared.D116
#print axioms Signed1329.Shared.D116.verified
namespace Raw1329.A117_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v6
    (fun a b ↦ (Route.aux (Shared.D117.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_12) aux0_875
end Raw1329.A117_0

namespace Signed1329.Shared.D117
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A117_0.sign
end Signed1329.Shared.D117
#print axioms Signed1329.Shared.D117.verified
namespace Raw1329.A118_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v6
    (fun a b ↦ (Route.aux (Shared.D118.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask6]; exact r0_40) aux0_875
end Raw1329.A118_0

namespace Signed1329.Shared.D118
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v6)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A118_0.sign
end Signed1329.Shared.D118
#print axioms Signed1329.Shared.D118.verified
namespace Raw1329.A119_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v14
    (fun a b ↦ (Route.aux (Shared.D119.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_29) aux0_875
end Raw1329.A119_0

namespace Signed1329.Shared.D119
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A119_0.sign
end Signed1329.Shared.D119
#print axioms Signed1329.Shared.D119.verified
