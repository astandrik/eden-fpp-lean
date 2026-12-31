import X7BookComplete
import X7Route
import X7Numeric250R0
import X7Numeric251R0
import X7Numeric252R0
import X7Numeric253R0
import X7Numeric254R0
import X7Numeric255R0
import X7Numeric256R0
import X7Numeric257R0
import X7Numeric258R0
import X7Numeric259R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A250_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v5
    (fun a b ↦ (Route.aux (Shared.D250.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_23) aux0_875
end Raw1329.A250_0

namespace Signed1329.Shared.D250
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A250_0.sign
end Signed1329.Shared.D250
#print axioms Signed1329.Shared.D250.verified
namespace Raw1329.A251_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v8 View.v5
    (fun a b ↦ (Route.aux (Shared.D251.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_23) aux0_875
end Raw1329.A251_0

namespace Signed1329.Shared.D251
theorem verified : Route.Covers 11 cells [(Raw1329.View.v8,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A251_0.sign
end Signed1329.Shared.D251
#print axioms Signed1329.Shared.D251.verified
namespace Raw1329.A252_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v6 View.v21
    (fun a b ↦ (Route.aux (Shared.D252.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_27) aux0_875
end Raw1329.A252_0

namespace Signed1329.Shared.D252
theorem verified : Route.Covers 9 cells [(Raw1329.View.v6,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A252_0.sign
end Signed1329.Shared.D252
#print axioms Signed1329.Shared.D252.verified
namespace Raw1329.A253_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v4 View.v21
    (fun a b ↦ (Route.aux (Shared.D253.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_36) aux0_875
end Raw1329.A253_0

namespace Signed1329.Shared.D253
theorem verified : Route.Covers 9 cells [(Raw1329.View.v4,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A253_0.sign
end Signed1329.Shared.D253
#print axioms Signed1329.Shared.D253.verified
namespace Raw1329.A254_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v4 View.v21
    (fun a b ↦ (Route.aux (Shared.D254.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_37) aux0_875
end Raw1329.A254_0

namespace Signed1329.Shared.D254
theorem verified : Route.Covers 9 cells [(Raw1329.View.v4,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A254_0.sign
end Signed1329.Shared.D254
#print axioms Signed1329.Shared.D254.verified
namespace Raw1329.A255_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v7 View.v21
    (fun a b ↦ (Route.aux (Shared.D255.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_27) aux0_875
end Raw1329.A255_0

namespace Signed1329.Shared.D255
theorem verified : Route.Covers 9 cells [(Raw1329.View.v7,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A255_0.sign
end Signed1329.Shared.D255
#print axioms Signed1329.Shared.D255.verified
namespace Raw1329.A256_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v3 View.v21
    (fun a b ↦ (Route.aux (Shared.D256.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_35) aux0_875
end Raw1329.A256_0

namespace Signed1329.Shared.D256
theorem verified : Route.Covers 9 cells [(Raw1329.View.v3,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A256_0.sign
end Signed1329.Shared.D256
#print axioms Signed1329.Shared.D256.verified
namespace Raw1329.A257_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v3 View.v21
    (fun a b ↦ (Route.aux (Shared.D257.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_40) aux0_875
end Raw1329.A257_0

namespace Signed1329.Shared.D257
theorem verified : Route.Covers 9 cells [(Raw1329.View.v3,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A257_0.sign
end Signed1329.Shared.D257
#print axioms Signed1329.Shared.D257.verified
namespace Raw1329.A258_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v12 View.v21
    (fun a b ↦ (Route.aux (Shared.D258.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_26) aux0_875
end Raw1329.A258_0

namespace Signed1329.Shared.D258
theorem verified : Route.Covers 9 cells [(Raw1329.View.v12,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A258_0.sign
end Signed1329.Shared.D258
#print axioms Signed1329.Shared.D258.verified
namespace Raw1329.A259_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v1 View.v21
    (fun a b ↦ (Route.aux (Shared.D259.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_34) aux0_875
end Raw1329.A259_0

namespace Signed1329.Shared.D259
theorem verified : Route.Covers 9 cells [(Raw1329.View.v1,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A259_0.sign
end Signed1329.Shared.D259
#print axioms Signed1329.Shared.D259.verified
