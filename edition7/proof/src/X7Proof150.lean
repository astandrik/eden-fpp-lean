import X7BookComplete
import X7Route
import X7Numeric150R0
import X7Numeric151R0
import X7Numeric152R0
import X7Numeric153R0
import X7Numeric154R0
import X7Numeric155R0
import X7Numeric156R0
import X7Numeric157R0
import X7Numeric158R0
import X7Numeric159R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A150_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D150.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_18) aux0_875
end Raw1329.A150_0

namespace Signed1329.Shared.D150
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A150_0.sign
end Signed1329.Shared.D150
#print axioms Signed1329.Shared.D150.verified
namespace Raw1329.A151_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v6 View.v5
    (fun a b ↦ (Route.aux (Shared.D151.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_19) aux0_875
end Raw1329.A151_0

namespace Signed1329.Shared.D151
theorem verified : Route.Covers 6 cells [(Raw1329.View.v6,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A151_0.sign
end Signed1329.Shared.D151
#print axioms Signed1329.Shared.D151.verified
namespace Raw1329.A152_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v5
    (fun a b ↦ (Route.aux (Shared.D152.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_25) aux0_875
end Raw1329.A152_0

namespace Signed1329.Shared.D152
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A152_0.sign
end Signed1329.Shared.D152
#print axioms Signed1329.Shared.D152.verified
namespace Raw1329.A153_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D153.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_19) aux0_875
end Raw1329.A153_0

namespace Signed1329.Shared.D153
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A153_0.sign
end Signed1329.Shared.D153
#print axioms Signed1329.Shared.D153.verified
namespace Raw1329.A154_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D154.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_18) aux0_875
end Raw1329.A154_0

namespace Signed1329.Shared.D154
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A154_0.sign
end Signed1329.Shared.D154
#print axioms Signed1329.Shared.D154.verified
namespace Raw1329.A155_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v3 View.v3
    (fun a b ↦ (Route.aux (Shared.D155.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_71) aux0_875
end Raw1329.A155_0

namespace Signed1329.Shared.D155
theorem verified : Route.Covers 1 cells [(Raw1329.View.v3,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A155_0.sign
end Signed1329.Shared.D155
#print axioms Signed1329.Shared.D155.verified
namespace Raw1329.A156_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v13
    (fun a b ↦ (Route.aux (Shared.D156.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_35) aux0_875
end Raw1329.A156_0

namespace Signed1329.Shared.D156
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A156_0.sign
end Signed1329.Shared.D156
#print axioms Signed1329.Shared.D156.verified
namespace Raw1329.A157_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D157.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_45) aux0_875
end Raw1329.A157_0

namespace Signed1329.Shared.D157
theorem verified : Route.Covers 4 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A157_0.sign
end Signed1329.Shared.D157
#print axioms Signed1329.Shared.D157.verified
namespace Raw1329.A158_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v13
    (fun a b ↦ (Route.aux (Shared.D158.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_41) aux0_875
end Raw1329.A158_0

namespace Signed1329.Shared.D158
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A158_0.sign
end Signed1329.Shared.D158
#print axioms Signed1329.Shared.D158.verified
namespace Raw1329.A159_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v13
    (fun a b ↦ (Route.aux (Shared.D159.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_41) aux0_875
end Raw1329.A159_0

namespace Signed1329.Shared.D159
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A159_0.sign
end Signed1329.Shared.D159
#print axioms Signed1329.Shared.D159.verified
