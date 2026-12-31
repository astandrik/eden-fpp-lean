import X7BookComplete
import X7Route
import X7Numeric110R0
import X7Numeric111R0
import X7Numeric112R0
import X7Numeric113R0
import X7Numeric114R0
import X7Numeric115R0
import X7Numeric116R0
import X7Numeric117R0
import X7Numeric118R0
import X7Numeric119R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A110_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v4 View.v16
    (fun a b ↦ (Route.aux (Shared.D110.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_26) aux0_875
end Raw1329.A110_0

namespace Signed1329.Shared.D110
theorem verified : Route.Covers 7 cells [(Raw1329.View.v4,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A110_0.sign
end Signed1329.Shared.D110
#print axioms Signed1329.Shared.D110.verified
namespace Raw1329.A111_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v12 View.v16
    (fun a b ↦ (Route.aux (Shared.D111.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_22) aux0_875
end Raw1329.A111_0

namespace Signed1329.Shared.D111
theorem verified : Route.Covers 7 cells [(Raw1329.View.v12,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A111_0.sign
end Signed1329.Shared.D111
#print axioms Signed1329.Shared.D111.verified
namespace Raw1329.A112_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v16
    (fun a b ↦ (Route.aux (Shared.D112.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_27) aux0_875
end Raw1329.A112_0

namespace Signed1329.Shared.D112
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A112_0.sign
end Signed1329.Shared.D112
#print axioms Signed1329.Shared.D112.verified
namespace Raw1329.A113_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v8 View.v16
    (fun a b ↦ (Route.aux (Shared.D113.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_24) aux0_875
end Raw1329.A113_0

namespace Signed1329.Shared.D113
theorem verified : Route.Covers 7 cells [(Raw1329.View.v8,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A113_0.sign
end Signed1329.Shared.D113
#print axioms Signed1329.Shared.D113.verified
namespace Raw1329.A114_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v8
    (fun a b ↦ (Route.aux (Shared.D114.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_32) aux0_875
end Raw1329.A114_0

namespace Signed1329.Shared.D114
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v8)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A114_0.sign
end Signed1329.Shared.D114
#print axioms Signed1329.Shared.D114.verified
namespace Raw1329.A115_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v8
    (fun a b ↦ (Route.aux (Shared.D115.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask8]; exact r0_62) aux0_875
end Raw1329.A115_0

namespace Signed1329.Shared.D115
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v8)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A115_0.sign
end Signed1329.Shared.D115
#print axioms Signed1329.Shared.D115.verified
namespace Raw1329.A116_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v6 View.v17
    (fun a b ↦ (Route.aux (Shared.D116.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_30) aux0_875
end Raw1329.A116_0

namespace Signed1329.Shared.D116
theorem verified : Route.Covers 2 cells [(Raw1329.View.v6,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A116_0.sign
end Signed1329.Shared.D116
#print axioms Signed1329.Shared.D116.verified
namespace Raw1329.A117_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D117.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_21) aux0_875
end Raw1329.A117_0

namespace Signed1329.Shared.D117
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A117_0.sign
end Signed1329.Shared.D117
#print axioms Signed1329.Shared.D117.verified
namespace Raw1329.A118_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D118.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_27) aux0_875
end Raw1329.A118_0

namespace Signed1329.Shared.D118
theorem verified : Route.Covers 2 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A118_0.sign
end Signed1329.Shared.D118
#print axioms Signed1329.Shared.D118.verified
namespace Raw1329.A119_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D119.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_35) aux0_875
end Raw1329.A119_0

namespace Signed1329.Shared.D119
theorem verified : Route.Covers 3 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A119_0.sign
end Signed1329.Shared.D119
#print axioms Signed1329.Shared.D119.verified
