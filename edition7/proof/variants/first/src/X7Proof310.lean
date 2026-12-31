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
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D310.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A310_0

namespace Signed1329.Shared.D310
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A310_0.sign
end Signed1329.Shared.D310
#print axioms Signed1329.Shared.D310.verified
namespace Raw1329.A311_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D311.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_22) aux0_875
end Raw1329.A311_0

namespace Signed1329.Shared.D311
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A311_0.sign
end Signed1329.Shared.D311
#print axioms Signed1329.Shared.D311.verified
namespace Raw1329.A312_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v9 View.v14
    (fun a b ↦ (Route.aux (Shared.D312.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_25) aux0_875
end Raw1329.A312_0

namespace Signed1329.Shared.D312
theorem verified : Route.Covers 5 cells [(Raw1329.View.v9,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A312_0.sign
end Signed1329.Shared.D312
#print axioms Signed1329.Shared.D312.verified
namespace Raw1329.A313_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D313.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_21) aux0_875
end Raw1329.A313_0

namespace Signed1329.Shared.D313
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A313_0.sign
end Signed1329.Shared.D313
#print axioms Signed1329.Shared.D313.verified
namespace Raw1329.A314_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D314.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_23) aux0_875
end Raw1329.A314_0

namespace Signed1329.Shared.D314
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A314_0.sign
end Signed1329.Shared.D314
#print axioms Signed1329.Shared.D314.verified
namespace Raw1329.A315_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D315.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_18) aux0_875
end Raw1329.A315_0

namespace Signed1329.Shared.D315
theorem verified : Route.Covers 2 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A315_0.sign
end Signed1329.Shared.D315
#print axioms Signed1329.Shared.D315.verified
namespace Raw1329.A316_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D316.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_10) aux0_875
end Raw1329.A316_0

namespace Signed1329.Shared.D316
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A316_0.sign
end Signed1329.Shared.D316
#print axioms Signed1329.Shared.D316.verified
namespace Raw1329.A317_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v9
    (fun a b ↦ (Route.aux (Shared.D317.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_7) aux0_875
end Raw1329.A317_0

namespace Signed1329.Shared.D317
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A317_0.sign
end Signed1329.Shared.D317
#print axioms Signed1329.Shared.D317.verified
namespace Raw1329.A318_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v9
    (fun a b ↦ (Route.aux (Shared.D318.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_8) aux0_875
end Raw1329.A318_0

namespace Signed1329.Shared.D318
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A318_0.sign
end Signed1329.Shared.D318
#print axioms Signed1329.Shared.D318.verified
namespace Raw1329.A319_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v9
    (fun a b ↦ (Route.aux (Shared.D319.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask9]; exact r0_12) aux0_875
end Raw1329.A319_0

namespace Signed1329.Shared.D319
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v9)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A319_0.sign
end Signed1329.Shared.D319
#print axioms Signed1329.Shared.D319.verified
