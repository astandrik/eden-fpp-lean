import X7BookComplete
import X7Route
import X7Numeric280R0
import X7Numeric281R0
import X7Numeric282R0
import X7Numeric283R0
import X7Numeric284R0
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
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D280.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_43) aux0_875
end Raw1329.A280_0

namespace Signed1329.Shared.D280
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A280_0.sign
end Signed1329.Shared.D280
#print axioms Signed1329.Shared.D280.verified
namespace Raw1329.A281_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D281.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_48) aux0_875
end Raw1329.A281_0

namespace Signed1329.Shared.D281
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A281_0.sign
end Signed1329.Shared.D281
#print axioms Signed1329.Shared.D281.verified
namespace Raw1329.A282_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v5
    (fun a b ↦ (Route.aux (Shared.D282.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_24) aux0_875
end Raw1329.A282_0

namespace Signed1329.Shared.D282
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A282_0.sign
end Signed1329.Shared.D282
#print axioms Signed1329.Shared.D282.verified
namespace Raw1329.A283_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v5
    (fun a b ↦ (Route.aux (Shared.D283.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_24) aux0_875
end Raw1329.A283_0

namespace Signed1329.Shared.D283
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A283_0.sign
end Signed1329.Shared.D283
#print axioms Signed1329.Shared.D283.verified
namespace Raw1329.A284_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v7 View.v5
    (fun a b ↦ (Route.aux (Shared.D284.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_23) aux0_875
end Raw1329.A284_0

namespace Signed1329.Shared.D284
theorem verified : Route.Covers 11 cells [(Raw1329.View.v7,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A284_0.sign
end Signed1329.Shared.D284
#print axioms Signed1329.Shared.D284.verified
namespace Raw1329.A285_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v3 View.v5
    (fun a b ↦ (Route.aux (Shared.D285.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_30) aux0_875
end Raw1329.A285_0

namespace Signed1329.Shared.D285
theorem verified : Route.Covers 12 cells [(Raw1329.View.v3,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A285_0.sign
end Signed1329.Shared.D285
#print axioms Signed1329.Shared.D285.verified
namespace Raw1329.A286_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v3 View.v16
    (fun a b ↦ (Route.aux (Shared.D286.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_39) aux0_875
end Raw1329.A286_0

namespace Signed1329.Shared.D286
theorem verified : Route.Covers 11 cells [(Raw1329.View.v3,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A286_0.sign
end Signed1329.Shared.D286
#print axioms Signed1329.Shared.D286.verified
namespace Raw1329.A287_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D287.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_45) aux0_875
end Raw1329.A287_0

namespace Signed1329.Shared.D287
theorem verified : Route.Covers 10 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A287_0.sign
end Signed1329.Shared.D287
#print axioms Signed1329.Shared.D287.verified
namespace Raw1329.A288_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D288.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_40) aux0_875
end Raw1329.A288_0

namespace Signed1329.Shared.D288
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A288_0.sign
end Signed1329.Shared.D288
#print axioms Signed1329.Shared.D288.verified
namespace Raw1329.A289_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D289.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_39) aux0_875
end Raw1329.A289_0

namespace Signed1329.Shared.D289
theorem verified : Route.Covers 11 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A289_0.sign
end Signed1329.Shared.D289
#print axioms Signed1329.Shared.D289.verified
