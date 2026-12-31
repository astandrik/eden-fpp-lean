import X7BookComplete
import X7Route
import X7Numeric140R0
import X7Numeric141R0
import X7Numeric142R0
import X7Numeric143R0
import X7Numeric144R0
import X7Numeric145R0
import X7Numeric146R0
import X7Numeric147R0
import X7Numeric148R0
import X7Numeric149R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A140_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v12 View.v0
    (fun a b ↦ (Route.aux (Shared.D140.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A140_0

namespace Signed1329.Shared.D140
theorem verified : Route.Covers 5 cells [(Raw1329.View.v12,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A140_0.sign
end Signed1329.Shared.D140
#print axioms Signed1329.Shared.D140.verified
namespace Raw1329.A141_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v0
    (fun a b ↦ (Route.aux (Shared.D141.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A141_0

namespace Signed1329.Shared.D141
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A141_0.sign
end Signed1329.Shared.D141
#print axioms Signed1329.Shared.D141.verified
namespace Raw1329.A142_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v8 View.v0
    (fun a b ↦ (Route.aux (Shared.D142.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A142_0

namespace Signed1329.Shared.D142
theorem verified : Route.Covers 5 cells [(Raw1329.View.v8,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A142_0.sign
end Signed1329.Shared.D142
#print axioms Signed1329.Shared.D142.verified
namespace Raw1329.A143_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v7 View.v0
    (fun a b ↦ (Route.aux (Shared.D143.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_58) aux0_875
end Raw1329.A143_0

namespace Signed1329.Shared.D143
theorem verified : Route.Covers 6 cells [(Raw1329.View.v7,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A143_0.sign
end Signed1329.Shared.D143
#print axioms Signed1329.Shared.D143.verified
namespace Raw1329.A144_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D144.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_65) aux0_875
end Raw1329.A144_0

namespace Signed1329.Shared.D144
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A144_0.sign
end Signed1329.Shared.D144
#print axioms Signed1329.Shared.D144.verified
namespace Raw1329.A145_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v3 View.v0
    (fun a b ↦ (Route.aux (Shared.D145.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_60) aux0_875
end Raw1329.A145_0

namespace Signed1329.Shared.D145
theorem verified : Route.Covers 6 cells [(Raw1329.View.v3,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A145_0.sign
end Signed1329.Shared.D145
#print axioms Signed1329.Shared.D145.verified
namespace Raw1329.A146_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D146.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_26) aux0_875
end Raw1329.A146_0

namespace Signed1329.Shared.D146
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A146_0.sign
end Signed1329.Shared.D146
#print axioms Signed1329.Shared.D146.verified
namespace Raw1329.A147_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v20 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask20]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v20 View.v4
    (fun a b ↦ (Route.aux (Shared.D147.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_52) aux0_875
end Raw1329.A147_0

namespace Signed1329.Shared.D147
theorem verified : Route.Covers 0 cells [(Raw1329.View.v20,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A147_0.sign
end Signed1329.Shared.D147
#print axioms Signed1329.Shared.D147.verified
namespace Raw1329.A148_0
open Signed1329
theorem aux0_875 : Segment.supported 1 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 1 0 View.v1 View.v4
    (fun a b ↦ (Route.aux (Shared.D148.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask4]; exact r0_32) aux0_875
end Raw1329.A148_0

namespace Signed1329.Shared.D148
theorem verified : Route.Covers 1 cells [(Raw1329.View.v1,Raw1329.View.v4)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A148_0.sign
end Signed1329.Shared.D148
#print axioms Signed1329.Shared.D148.verified
namespace Raw1329.A149_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D149.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_15) aux0_875
end Raw1329.A149_0

namespace Signed1329.Shared.D149
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A149_0.sign
end Signed1329.Shared.D149
#print axioms Signed1329.Shared.D149.verified
