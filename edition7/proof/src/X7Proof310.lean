import X7BookComplete
import X7Route
import X7Numeric310R0
import X7Numeric311R0
import X7Numeric312R0
import X7Numeric313R0
import X7Numeric314R0
import X7Numeric315R0
import X7Numeric316R0
import X7Numeric317R0
import X7Numeric318R0
import X7Numeric319R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A310_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v22 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask22]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v22 View.v21
    (fun a b ↦ (Route.aux (Shared.D310.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_31) aux0_875
end Raw1329.A310_0

namespace Signed1329.Shared.D310
theorem verified : Route.Covers 12 cells [(Raw1329.View.v22,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A310_0.sign
end Signed1329.Shared.D310
#print axioms Signed1329.Shared.D310.verified
namespace Raw1329.A311_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v22 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask22]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v22 View.v13
    (fun a b ↦ (Route.aux (Shared.D311.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_41) aux0_875
end Raw1329.A311_0

namespace Signed1329.Shared.D311
theorem verified : Route.Covers 9 cells [(Raw1329.View.v22,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A311_0.sign
end Signed1329.Shared.D311
#print axioms Signed1329.Shared.D311.verified
namespace Raw1329.A312_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v22 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask22]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v22 View.v2
    (fun a b ↦ (Route.aux (Shared.D312.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_21) aux0_875
end Raw1329.A312_0

namespace Signed1329.Shared.D312
theorem verified : Route.Covers 9 cells [(Raw1329.View.v22,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A312_0.sign
end Signed1329.Shared.D312
#print axioms Signed1329.Shared.D312.verified
namespace Raw1329.A313_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v23 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask23]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v23 View.v13
    (fun a b ↦ (Route.aux (Shared.D313.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_43) aux0_875
end Raw1329.A313_0

namespace Signed1329.Shared.D313
theorem verified : Route.Covers 12 cells [(Raw1329.View.v23,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A313_0.sign
end Signed1329.Shared.D313
#print axioms Signed1329.Shared.D313.verified
namespace Raw1329.A314_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v24 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask24]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v24 View.v0
    (fun a b ↦ (Route.aux (Shared.D314.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A314_0

namespace Signed1329.Shared.D314
theorem verified : Route.Covers 12 cells [(Raw1329.View.v24,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A314_0.sign
end Signed1329.Shared.D314
#print axioms Signed1329.Shared.D314.verified
namespace Raw1329.A315_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v2
    (fun a b ↦ (Route.aux (Shared.D315.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_50) aux0_875
end Raw1329.A315_0

namespace Signed1329.Shared.D315
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A315_0.sign
end Signed1329.Shared.D315
#print axioms Signed1329.Shared.D315.verified
namespace Raw1329.A316_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v5
    (fun a b ↦ (Route.aux (Shared.D316.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_30) aux0_875
end Raw1329.A316_0

namespace Signed1329.Shared.D316
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A316_0.sign
end Signed1329.Shared.D316
#print axioms Signed1329.Shared.D316.verified
namespace Raw1329.A317_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v21
    (fun a b ↦ (Route.aux (Shared.D317.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_33) aux0_875
end Raw1329.A317_0

namespace Signed1329.Shared.D317
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A317_0.sign
end Signed1329.Shared.D317
#print axioms Signed1329.Shared.D317.verified
namespace Raw1329.A318_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v13
    (fun a b ↦ (Route.aux (Shared.D318.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_43) aux0_875
end Raw1329.A318_0

namespace Signed1329.Shared.D318
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A318_0.sign
end Signed1329.Shared.D318
#print axioms Signed1329.Shared.D318.verified
namespace Raw1329.A319_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v25 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask25]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v25 View.v2
    (fun a b ↦ (Route.aux (Shared.D319.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_34) aux0_875
end Raw1329.A319_0

namespace Signed1329.Shared.D319
theorem verified : Route.Covers 20 cells [(Raw1329.View.v25,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A319_0.sign
end Signed1329.Shared.D319
#print axioms Signed1329.Shared.D319.verified
