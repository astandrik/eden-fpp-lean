import X7BookComplete
import X7Route
import X7Numeric020R0
import X7Numeric021R0
import X7Numeric022R0
import X7Numeric023R0
import X7Numeric024R0
import X7Numeric025R0
import X7Numeric026R0
import X7Numeric027R0
import X7Numeric028R0
import X7Numeric029R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A20_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D20.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_7) aux0_875
end Raw1329.A20_0

namespace Signed1329.Shared.D20
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A20_0.sign
end Signed1329.Shared.D20
#print axioms Signed1329.Shared.D20.verified
namespace Raw1329.A21_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v4 View.v4
    (fun a b ↦ (Route.aux (Shared.D21.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_13) aux0_875
end Raw1329.A21_0

namespace Signed1329.Shared.D21
theorem verified : Route.Covers 1 cells [(Raw1329.View.v4,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A21_0.sign
end Signed1329.Shared.D21
#print axioms Signed1329.Shared.D21.verified
namespace Raw1329.A22_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v8 View.v4
    (fun a b ↦ (Route.aux (Shared.D22.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_24) aux0_875
end Raw1329.A22_0

namespace Signed1329.Shared.D22
theorem verified : Route.Covers 1 cells [(Raw1329.View.v8,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A22_0.sign
end Signed1329.Shared.D22
#print axioms Signed1329.Shared.D22.verified
namespace Raw1329.A23_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v4
    (fun a b ↦ (Route.aux (Shared.D23.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_27) aux0_875
end Raw1329.A23_0

namespace Signed1329.Shared.D23
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A23_0.sign
end Signed1329.Shared.D23
#print axioms Signed1329.Shared.D23.verified
namespace Raw1329.A24_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v0 View.v4
    (fun a b ↦ (Route.aux (Shared.D24.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_25) aux0_875
end Raw1329.A24_0

namespace Signed1329.Shared.D24
theorem verified : Route.Covers 1 cells [(Raw1329.View.v0,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A24_0.sign
end Signed1329.Shared.D24
#print axioms Signed1329.Shared.D24.verified
namespace Raw1329.A25_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v5
    (fun a b ↦ (Route.aux (Shared.D25.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_18) aux0_875
end Raw1329.A25_0

namespace Signed1329.Shared.D25
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A25_0.sign
end Signed1329.Shared.D25
#print axioms Signed1329.Shared.D25.verified
namespace Raw1329.A26_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D26.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_29) aux0_875
end Raw1329.A26_0

namespace Signed1329.Shared.D26
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A26_0.sign
end Signed1329.Shared.D26
#print axioms Signed1329.Shared.D26.verified
namespace Raw1329.A27_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v5
    (fun a b ↦ (Route.aux (Shared.D27.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_20) aux0_875
end Raw1329.A27_0

namespace Signed1329.Shared.D27
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A27_0.sign
end Signed1329.Shared.D27
#print axioms Signed1329.Shared.D27.verified
namespace Raw1329.A28_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v12 View.v5
    (fun a b ↦ (Route.aux (Shared.D28.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_20) aux0_875
end Raw1329.A28_0

namespace Signed1329.Shared.D28
theorem verified : Route.Covers 5 cells [(Raw1329.View.v12,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A28_0.sign
end Signed1329.Shared.D28
#print axioms Signed1329.Shared.D28.verified
namespace Raw1329.A29_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v5
    (fun a b ↦ (Route.aux (Shared.D29.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_18) aux0_875
end Raw1329.A29_0

namespace Signed1329.Shared.D29
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A29_0.sign
end Signed1329.Shared.D29
#print axioms Signed1329.Shared.D29.verified
