import X7BookComplete
import X7Route
import X7Numeric270R0
import X7Numeric271R0
import X7Numeric272R0
import X7Numeric273R0
import X7Numeric274R0
import X7Numeric275R0
import X7Numeric276R0
import X7Numeric277R0
import X7Numeric278R0
import X7Numeric279R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A270_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v4 View.v16
    (fun a b ↦ (Route.aux (Shared.D270.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_35) aux0_875
end Raw1329.A270_0

namespace Signed1329.Shared.D270
theorem verified : Route.Covers 11 cells [(Raw1329.View.v4,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A270_0.sign
end Signed1329.Shared.D270
#print axioms Signed1329.Shared.D270.verified
namespace Raw1329.A271_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v12 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask12]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v12 View.v16
    (fun a b ↦ (Route.aux (Shared.D271.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_33) aux0_875
end Raw1329.A271_0

namespace Signed1329.Shared.D271
theorem verified : Route.Covers 11 cells [(Raw1329.View.v12,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A271_0.sign
end Signed1329.Shared.D271
#print axioms Signed1329.Shared.D271.verified
namespace Raw1329.A272_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v1 View.v16
    (fun a b ↦ (Route.aux (Shared.D272.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_35) aux0_875
end Raw1329.A272_0

namespace Signed1329.Shared.D272
theorem verified : Route.Covers 11 cells [(Raw1329.View.v1,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A272_0.sign
end Signed1329.Shared.D272
#print axioms Signed1329.Shared.D272.verified
namespace Raw1329.A273_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v8 View.v16
    (fun a b ↦ (Route.aux (Shared.D273.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_34) aux0_875
end Raw1329.A273_0

namespace Signed1329.Shared.D273
theorem verified : Route.Covers 11 cells [(Raw1329.View.v8,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A273_0.sign
end Signed1329.Shared.D273
#print axioms Signed1329.Shared.D273.verified
namespace Raw1329.A274_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D274.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_23) aux0_875
end Raw1329.A274_0

namespace Signed1329.Shared.D274
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A274_0.sign
end Signed1329.Shared.D274
#print axioms Signed1329.Shared.D274.verified
namespace Raw1329.A275_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v0 View.v21
    (fun a b ↦ (Route.aux (Shared.D275.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask21]; exact r0_32) aux0_875
end Raw1329.A275_0

namespace Signed1329.Shared.D275
theorem verified : Route.Covers 9 cells [(Raw1329.View.v0,Raw1329.View.v21)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A275_0.sign
end Signed1329.Shared.D275
#print axioms Signed1329.Shared.D275.verified
namespace Raw1329.A276_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v3 View.v2
    (fun a b ↦ (Route.aux (Shared.D276.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_35) aux0_875
end Raw1329.A276_0

namespace Signed1329.Shared.D276
theorem verified : Route.Covers 10 cells [(Raw1329.View.v3,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A276_0.sign
end Signed1329.Shared.D276
#print axioms Signed1329.Shared.D276.verified
namespace Raw1329.A277_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D277.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A277_0

namespace Signed1329.Shared.D277
theorem verified : Route.Covers 10 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A277_0.sign
end Signed1329.Shared.D277
#print axioms Signed1329.Shared.D277.verified
namespace Raw1329.A278_0
open Signed1329
theorem aux0_875 : Segment.supported 11 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 11 0 View.v0 View.v16
    (fun a b ↦ (Route.aux (Shared.D278.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask16]; exact r0_34) aux0_875
end Raw1329.A278_0

namespace Signed1329.Shared.D278
theorem verified : Route.Covers 11 cells [(Raw1329.View.v0,Raw1329.View.v16)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A278_0.sign
end Signed1329.Shared.D278
#print axioms Signed1329.Shared.D278.verified
namespace Raw1329.A279_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v4 View.v2
    (fun a b ↦ (Route.aux (Shared.D279.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_50) aux0_875
end Raw1329.A279_0

namespace Signed1329.Shared.D279
theorem verified : Route.Covers 10 cells [(Raw1329.View.v4,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A279_0.sign
end Signed1329.Shared.D279
#print axioms Signed1329.Shared.D279.verified
