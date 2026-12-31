import X7BookComplete
import X7Route
import X7Numeric010R0
import X7Numeric011R0
import X7Numeric012R0
import X7Numeric013R0
import X7Numeric014R0
import X7Numeric015R0
import X7Numeric016R0
import X7Numeric017R0
import X7Numeric018R0
import X7Numeric019R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A10_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D10.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A10_0

namespace Signed1329.Shared.D10
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A10_0.sign
end Signed1329.Shared.D10
#print axioms Signed1329.Shared.D10.verified
namespace Raw1329.A11_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v5 View.v1
    (fun a b ↦ (Route.aux (Shared.D11.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A11_0

namespace Signed1329.Shared.D11
theorem verified : Route.Covers 5 cells [(Raw1329.View.v5,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A11_0.sign
end Signed1329.Shared.D11
#print axioms Signed1329.Shared.D11.verified
namespace Raw1329.A12_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v6 View.v1
    (fun a b ↦ (Route.aux (Shared.D12.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A12_0

namespace Signed1329.Shared.D12
theorem verified : Route.Covers 5 cells [(Raw1329.View.v6,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A12_0.sign
end Signed1329.Shared.D12
#print axioms Signed1329.Shared.D12.verified
namespace Raw1329.A13_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v7 View.v1
    (fun a b ↦ (Route.aux (Shared.D13.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A13_0

namespace Signed1329.Shared.D13
theorem verified : Route.Covers 5 cells [(Raw1329.View.v7,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A13_0.sign
end Signed1329.Shared.D13
#print axioms Signed1329.Shared.D13.verified
namespace Raw1329.A14_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D14.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_71) aux0_875
end Raw1329.A14_0

namespace Signed1329.Shared.D14
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A14_0.sign
end Signed1329.Shared.D14
#print axioms Signed1329.Shared.D14.verified
namespace Raw1329.A15_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v1
    (fun a b ↦ (Route.aux (Shared.D15.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_65) aux0_875
end Raw1329.A15_0

namespace Signed1329.Shared.D15
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A15_0.sign
end Signed1329.Shared.D15
#print axioms Signed1329.Shared.D15.verified
namespace Raw1329.A16_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D16.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_50) aux0_875
end Raw1329.A16_0

namespace Signed1329.Shared.D16
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A16_0.sign
end Signed1329.Shared.D16
#print axioms Signed1329.Shared.D16.verified
namespace Raw1329.A17_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v1
    (fun a b ↦ (Route.aux (Shared.D17.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_59) aux0_875
end Raw1329.A17_0

namespace Signed1329.Shared.D17
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A17_0.sign
end Signed1329.Shared.D17
#print axioms Signed1329.Shared.D17.verified
namespace Raw1329.A18_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D18.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_50) aux0_875
end Raw1329.A18_0

namespace Signed1329.Shared.D18
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A18_0.sign
end Signed1329.Shared.D18
#print axioms Signed1329.Shared.D18.verified
namespace Raw1329.A19_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v3 View.v1
    (fun a b ↦ (Route.aux (Shared.D19.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask1]; exact r0_53) aux0_875
end Raw1329.A19_0

namespace Signed1329.Shared.D19
theorem verified : Route.Covers 4 cells [(Raw1329.View.v3,Raw1329.View.v1)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A19_0.sign
end Signed1329.Shared.D19
#print axioms Signed1329.Shared.D19.verified
