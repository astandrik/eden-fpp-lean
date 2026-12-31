import X7BookComplete
import X7Route
import X7Numeric340R0
import X7Numeric341R0
import X7Numeric342R0
import X7Numeric343R0
import X7Numeric344R0
import X7Numeric345R0
import X7Numeric346R0
import X7Numeric347R0
import X7Numeric348R0
import X7Numeric349R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A340_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v5 View.v1
    (fun a b ↦ (Route.aux (Shared.D340.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_44) aux0_875
end Raw1329.A340_0

namespace Signed1329.Shared.D340
theorem verified : Route.Covers 4 cells [(Raw1329.View.v5,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A340_0.sign
end Signed1329.Shared.D340
#print axioms Signed1329.Shared.D340.verified
namespace Raw1329.A341_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D341.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_36) aux0_875
end Raw1329.A341_0

namespace Signed1329.Shared.D341
theorem verified : Route.Covers 4 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A341_0.sign
end Signed1329.Shared.D341
#print axioms Signed1329.Shared.D341.verified
namespace Raw1329.A342_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v7 View.v1
    (fun a b ↦ (Route.aux (Shared.D342.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_40) aux0_875
end Raw1329.A342_0

namespace Signed1329.Shared.D342
theorem verified : Route.Covers 4 cells [(Raw1329.View.v7,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A342_0.sign
end Signed1329.Shared.D342
#print axioms Signed1329.Shared.D342.verified
namespace Raw1329.A343_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D343.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_38) aux0_875
end Raw1329.A343_0

namespace Signed1329.Shared.D343
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A343_0.sign
end Signed1329.Shared.D343
#print axioms Signed1329.Shared.D343.verified
namespace Raw1329.A344_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D344.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_38) aux0_875
end Raw1329.A344_0

namespace Signed1329.Shared.D344
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A344_0.sign
end Signed1329.Shared.D344
#print axioms Signed1329.Shared.D344.verified
namespace Raw1329.A345_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v8 View.v1
    (fun a b ↦ (Route.aux (Shared.D345.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_40) aux0_875
end Raw1329.A345_0

namespace Signed1329.Shared.D345
theorem verified : Route.Covers 4 cells [(Raw1329.View.v8,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A345_0.sign
end Signed1329.Shared.D345
#print axioms Signed1329.Shared.D345.verified
namespace Raw1329.A346_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D346.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_41) aux0_875
end Raw1329.A346_0

namespace Signed1329.Shared.D346
theorem verified : Route.Covers 4 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A346_0.sign
end Signed1329.Shared.D346
#print axioms Signed1329.Shared.D346.verified
namespace Raw1329.A347_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D347.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_50) aux0_875
end Raw1329.A347_0

namespace Signed1329.Shared.D347
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A347_0.sign
end Signed1329.Shared.D347
#print axioms Signed1329.Shared.D347.verified
namespace Raw1329.A348_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D348.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_52) aux0_875
end Raw1329.A348_0

namespace Signed1329.Shared.D348
theorem verified : Route.Covers 3 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A348_0.sign
end Signed1329.Shared.D348
#print axioms Signed1329.Shared.D348.verified
namespace Raw1329.A349_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v5 View.v1
    (fun a b ↦ (Route.aux (Shared.D349.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_45) aux0_875
end Raw1329.A349_0

namespace Signed1329.Shared.D349
theorem verified : Route.Covers 3 cells [(Raw1329.View.v5,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A349_0.sign
end Signed1329.Shared.D349
#print axioms Signed1329.Shared.D349.verified
