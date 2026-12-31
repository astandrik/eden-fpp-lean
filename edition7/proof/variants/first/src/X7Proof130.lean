import X7BookComplete
import X7Route
import X7Numeric130R0
import X7Numeric131R0
import X7Numeric132R0
import X7Numeric133R0
import X7Numeric134R0
import X7Numeric135R0
import X7Numeric136R0
import X7Numeric137R0
import X7Numeric138R0
import X7Numeric139R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A130_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v9 View.v14
    (fun a b ↦ (Route.aux (Shared.D130.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_21) aux0_875
end Raw1329.A130_0

namespace Signed1329.Shared.D130
theorem verified : Route.Covers 10 cells [(Raw1329.View.v9,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A130_0.sign
end Signed1329.Shared.D130
#print axioms Signed1329.Shared.D130.verified
namespace Raw1329.A131_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v16 View.v14
    (fun a b ↦ (Route.aux (Shared.D131.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_23) aux0_875
end Raw1329.A131_0

namespace Signed1329.Shared.D131
theorem verified : Route.Covers 9 cells [(Raw1329.View.v16,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A131_0.sign
end Signed1329.Shared.D131
#print axioms Signed1329.Shared.D131.verified
namespace Raw1329.A132_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D132.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_21) aux0_875
end Raw1329.A132_0

namespace Signed1329.Shared.D132
theorem verified : Route.Covers 7 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A132_0.sign
end Signed1329.Shared.D132
#print axioms Signed1329.Shared.D132.verified
namespace Raw1329.A133_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D133.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_17) aux0_875
end Raw1329.A133_0

namespace Signed1329.Shared.D133
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A133_0.sign
end Signed1329.Shared.D133
#print axioms Signed1329.Shared.D133.verified
namespace Raw1329.A134_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D134.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_18) aux0_875
end Raw1329.A134_0

namespace Signed1329.Shared.D134
theorem verified : Route.Covers 6 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A134_0.sign
end Signed1329.Shared.D134
#print axioms Signed1329.Shared.D134.verified
namespace Raw1329.A135_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v14
    (fun a b ↦ (Route.aux (Shared.D135.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_20) aux0_875
end Raw1329.A135_0

namespace Signed1329.Shared.D135
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A135_0.sign
end Signed1329.Shared.D135
#print axioms Signed1329.Shared.D135.verified
namespace Raw1329.A136_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D136.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_18) aux0_875
end Raw1329.A136_0

namespace Signed1329.Shared.D136
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A136_0.sign
end Signed1329.Shared.D136
#print axioms Signed1329.Shared.D136.verified
namespace Raw1329.A137_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v14
    (fun a b ↦ (Route.aux (Shared.D137.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_18) aux0_875
end Raw1329.A137_0

namespace Signed1329.Shared.D137
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A137_0.sign
end Signed1329.Shared.D137
#print axioms Signed1329.Shared.D137.verified
namespace Raw1329.A138_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v9 View.v14
    (fun a b ↦ (Route.aux (Shared.D138.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_15) aux0_875
end Raw1329.A138_0

namespace Signed1329.Shared.D138
theorem verified : Route.Covers 6 cells [(Raw1329.View.v9,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A138_0.sign
end Signed1329.Shared.D138
#print axioms Signed1329.Shared.D138.verified
namespace Raw1329.A139_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v14
    (fun a b ↦ (Route.aux (Shared.D139.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask14]; exact r0_17) aux0_875
end Raw1329.A139_0

namespace Signed1329.Shared.D139
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v14)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A139_0.sign
end Signed1329.Shared.D139
#print axioms Signed1329.Shared.D139.verified
