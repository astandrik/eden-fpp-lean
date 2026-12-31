import X7BookComplete
import X7Route
import X7Numeric280R0
import X7Numeric281R0
import X7Numeric282R0
import X7Numeric283R0
import X7Numeric284R0
import X7Numeric284R1
import X7Numeric285R0
import X7Numeric286R0
import X7Numeric287R0
import X7Numeric288R0
import X7Numeric289R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A280_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v4
    (fun a b ↦ (Route.aux (Shared.D280.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_13) aux0_875
end Raw1329.A280_0

namespace Signed1329.Shared.D280
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A280_0.sign
end Signed1329.Shared.D280
#print axioms Signed1329.Shared.D280.verified
namespace Raw1329.A281_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v4
    (fun a b ↦ (Route.aux (Shared.D281.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_33) aux0_875
end Raw1329.A281_0

namespace Signed1329.Shared.D281
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A281_0.sign
end Signed1329.Shared.D281
#print axioms Signed1329.Shared.D281.verified
namespace Raw1329.A282_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v24 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask24]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v24 View.v4
    (fun a b ↦ (Route.aux (Shared.D282.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_51) aux0_875
end Raw1329.A282_0

namespace Signed1329.Shared.D282
theorem verified : Route.Covers 0 cells [(Raw1329.View.v24,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A282_0.sign
end Signed1329.Shared.D282
#print axioms Signed1329.Shared.D282.verified
namespace Raw1329.A283_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v23 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask23]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v23 View.v4
    (fun a b ↦ (Route.aux (Shared.D283.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_14) aux0_875
end Raw1329.A283_0

namespace Signed1329.Shared.D283
theorem verified : Route.Covers 0 cells [(Raw1329.View.v23,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A283_0.sign
end Signed1329.Shared.D283
#print axioms Signed1329.Shared.D283.verified
namespace Raw1329.A284_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v19 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask19]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v19 View.v4
    (fun a b ↦ (Route.aux (Shared.D284.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_21) aux0_875
end Raw1329.A284_0
namespace Raw1329.A284_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v20 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask20]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v20 View.v19
    (fun a b ↦ (Route.aux (Shared.D284.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask19]; exact r0_22) aux0_875
end Raw1329.A284_1

namespace Signed1329.Shared.D284
theorem verified : Route.Covers 0 cells [(Raw1329.View.v19,Raw1329.View.v4),(Raw1329.View.v20,Raw1329.View.v19)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A284_0.sign
  · exact Raw1329.A284_1.sign
end Signed1329.Shared.D284
#print axioms Signed1329.Shared.D284.verified
namespace Raw1329.A285_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v14
    (fun a b ↦ (Route.aux (Shared.D285.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_44) aux0_875
end Raw1329.A285_0

namespace Signed1329.Shared.D285
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A285_0.sign
end Signed1329.Shared.D285
#print axioms Signed1329.Shared.D285.verified
namespace Raw1329.A286_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D286.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_47) aux0_875
end Raw1329.A286_0

namespace Signed1329.Shared.D286
theorem verified : Route.Covers 12 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A286_0.sign
end Signed1329.Shared.D286
#print axioms Signed1329.Shared.D286.verified
namespace Raw1329.A287_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D287.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_45) aux0_875
end Raw1329.A287_0

namespace Signed1329.Shared.D287
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A287_0.sign
end Signed1329.Shared.D287
#print axioms Signed1329.Shared.D287.verified
namespace Raw1329.A288_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D288.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_41) aux0_875
end Raw1329.A288_0

namespace Signed1329.Shared.D288
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A288_0.sign
end Signed1329.Shared.D288
#print axioms Signed1329.Shared.D288.verified
namespace Raw1329.A289_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D289.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_49) aux0_875
end Raw1329.A289_0

namespace Signed1329.Shared.D289
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A289_0.sign
end Signed1329.Shared.D289
#print axioms Signed1329.Shared.D289.verified
