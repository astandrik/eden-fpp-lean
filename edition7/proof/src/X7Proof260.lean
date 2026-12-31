import X7BookComplete
import X7Route
import X7Numeric260R0
import X7Numeric261R0
import X7Numeric262R0
import X7Numeric263R0
import X7Numeric264R0
import X7Numeric265R0
import X7Numeric266R0
import X7Numeric267R0
import X7Numeric268R0
import X7Numeric269R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A260_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v8 View.v21
    (fun a b ↦ (Route.aux (Shared.D260.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_27) aux0_875
end Raw1329.A260_0

namespace Signed1329.Shared.D260
theorem verified : Route.Covers 9 cells [(Raw1329.View.v8,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A260_0.sign
end Signed1329.Shared.D260
#print axioms Signed1329.Shared.D260.verified
namespace Raw1329.A261_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D261.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A261_0

namespace Signed1329.Shared.D261
theorem verified : Route.Covers 10 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A261_0.sign
end Signed1329.Shared.D261
#print axioms Signed1329.Shared.D261.verified
namespace Raw1329.A262_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D262.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_26) aux0_875
end Raw1329.A262_0

namespace Signed1329.Shared.D262
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A262_0.sign
end Signed1329.Shared.D262
#print axioms Signed1329.Shared.D262.verified
namespace Raw1329.A263_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D263.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A263_0

namespace Signed1329.Shared.D263
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A263_0.sign
end Signed1329.Shared.D263
#print axioms Signed1329.Shared.D263.verified
namespace Raw1329.A264_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D264.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_32) aux0_875
end Raw1329.A264_0

namespace Signed1329.Shared.D264
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A264_0.sign
end Signed1329.Shared.D264
#print axioms Signed1329.Shared.D264.verified
namespace Raw1329.A265_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v12 View.v2
    (fun a b ↦ (Route.aux (Shared.D265.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_21) aux0_875
end Raw1329.A265_0

namespace Signed1329.Shared.D265
theorem verified : Route.Covers 10 cells [(Raw1329.View.v12,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A265_0.sign
end Signed1329.Shared.D265
#print axioms Signed1329.Shared.D265.verified
namespace Raw1329.A266_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v2
    (fun a b ↦ (Route.aux (Shared.D266.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_26) aux0_875
end Raw1329.A266_0

namespace Signed1329.Shared.D266
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A266_0.sign
end Signed1329.Shared.D266
#print axioms Signed1329.Shared.D266.verified
namespace Raw1329.A267_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D267.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_22) aux0_875
end Raw1329.A267_0

namespace Signed1329.Shared.D267
theorem verified : Route.Covers 10 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A267_0.sign
end Signed1329.Shared.D267
#print axioms Signed1329.Shared.D267.verified
namespace Raw1329.A268_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v6 View.v16
    (fun a b ↦ (Route.aux (Shared.D268.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_33) aux0_875
end Raw1329.A268_0

namespace Signed1329.Shared.D268
theorem verified : Route.Covers 11 cells [(Raw1329.View.v6,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A268_0.sign
end Signed1329.Shared.D268
#print axioms Signed1329.Shared.D268.verified
namespace Raw1329.A269_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v16
    (fun a b ↦ (Route.aux (Shared.D269.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_37) aux0_875
end Raw1329.A269_0

namespace Signed1329.Shared.D269
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A269_0.sign
end Signed1329.Shared.D269
#print axioms Signed1329.Shared.D269.verified
