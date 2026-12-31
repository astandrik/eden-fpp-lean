import X7BookComplete
import X7Route
import X7Numeric010R0
import X7Numeric011R0
import X7Numeric012R0
import X7Numeric013R0
import X7Numeric014R0
import X7Numeric014R1
import X7Numeric015R0
import X7Numeric016R0
import X7Numeric017R0
import X7Numeric018R0
import X7Numeric019R0
import X7Numeric019R1
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A10_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D10.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_38) aux0_875
end Raw1329.A10_0

namespace Signed1329.Shared.D10
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A10_0.sign
end Signed1329.Shared.D10
#print axioms Signed1329.Shared.D10.verified
namespace Raw1329.A11_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D11.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_49) aux0_875
end Raw1329.A11_0

namespace Signed1329.Shared.D11
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A11_0.sign
end Signed1329.Shared.D11
#print axioms Signed1329.Shared.D11.verified
namespace Raw1329.A12_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v6 View.v2
    (fun a b ↦ (Route.aux (Shared.D12.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_39) aux0_875
end Raw1329.A12_0

namespace Signed1329.Shared.D12
theorem verified : Route.Covers 11 cells [(Raw1329.View.v6,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A12_0.sign
end Signed1329.Shared.D12
#print axioms Signed1329.Shared.D12.verified
namespace Raw1329.A13_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v8 View.v2
    (fun a b ↦ (Route.aux (Shared.D13.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A13_0

namespace Signed1329.Shared.D13
theorem verified : Route.Covers 6 cells [(Raw1329.View.v8,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A13_0.sign
end Signed1329.Shared.D13
#print axioms Signed1329.Shared.D13.verified
namespace Raw1329.A14_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v4
    (fun a b ↦ (Route.aux (Shared.D14.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_21) aux0_875
end Raw1329.A14_0
namespace Raw1329.A14_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v9 View.v5
    (fun a b ↦ (Route.aux (Shared.D14.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_22) aux0_875
end Raw1329.A14_1

namespace Signed1329.Shared.D14
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v4),(Raw1329.View.v9,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A14_0.sign
  · exact Raw1329.A14_1.sign
end Signed1329.Shared.D14
#print axioms Signed1329.Shared.D14.verified
namespace Raw1329.A15_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v10 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask10]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v10 View.v4
    (fun a b ↦ (Route.aux (Shared.D15.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_13) aux0_875
end Raw1329.A15_0

namespace Signed1329.Shared.D15
theorem verified : Route.Covers 0 cells [(Raw1329.View.v10,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A15_0.sign
end Signed1329.Shared.D15
#print axioms Signed1329.Shared.D15.verified
namespace Raw1329.A16_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v1 View.v4
    (fun a b ↦ (Route.aux (Shared.D16.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_33) aux0_875
end Raw1329.A16_0

namespace Signed1329.Shared.D16
theorem verified : Route.Covers 0 cells [(Raw1329.View.v1,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A16_0.sign
end Signed1329.Shared.D16
#print axioms Signed1329.Shared.D16.verified
namespace Raw1329.A17_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v8 View.v4
    (fun a b ↦ (Route.aux (Shared.D17.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_13) aux0_875
end Raw1329.A17_0

namespace Signed1329.Shared.D17
theorem verified : Route.Covers 0 cells [(Raw1329.View.v8,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A17_0.sign
end Signed1329.Shared.D17
#print axioms Signed1329.Shared.D17.verified
namespace Raw1329.A18_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v0 View.v4
    (fun a b ↦ (Route.aux (Shared.D18.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_41) aux0_875
end Raw1329.A18_0

namespace Signed1329.Shared.D18
theorem verified : Route.Covers 0 cells [(Raw1329.View.v0,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A18_0.sign
end Signed1329.Shared.D18
#print axioms Signed1329.Shared.D18.verified
namespace Raw1329.A19_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v2 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask2]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v2 View.v4
    (fun a b ↦ (Route.aux (Shared.D19.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_9) aux0_875
end Raw1329.A19_0
namespace Raw1329.A19_1
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v11 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask11]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v11 View.v5
    (fun a b ↦ (Route.aux (Shared.D19.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_8) aux0_875
end Raw1329.A19_1

namespace Signed1329.Shared.D19
theorem verified : Route.Covers 1 cells [(Raw1329.View.v2,Raw1329.View.v4),(Raw1329.View.v11,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A19_0.sign
  · exact Raw1329.A19_1.sign
end Signed1329.Shared.D19
#print axioms Signed1329.Shared.D19.verified
