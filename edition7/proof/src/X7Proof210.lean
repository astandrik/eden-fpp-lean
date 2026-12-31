import X7BookComplete
import X7Route
import X7Numeric210R0
import X7Numeric211R0
import X7Numeric212R0
import X7Numeric213R0
import X7Numeric214R0
import X7Numeric215R0
import X7Numeric216R0
import X7Numeric217R0
import X7Numeric218R0
import X7Numeric219R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A210_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v13
    (fun a b ↦ (Route.aux (Shared.D210.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask13]; exact r0_46) aux0_875
end Raw1329.A210_0

namespace Signed1329.Shared.D210
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v13)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A210_0.sign
end Signed1329.Shared.D210
#print axioms Signed1329.Shared.D210.verified
namespace Raw1329.A211_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D211.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A211_0

namespace Signed1329.Shared.D211
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A211_0.sign
end Signed1329.Shared.D211
#print axioms Signed1329.Shared.D211.verified
namespace Raw1329.A212_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v0 View.v17
    (fun a b ↦ (Route.aux (Shared.D212.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_48) aux0_875
end Raw1329.A212_0

namespace Signed1329.Shared.D212
theorem verified : Route.Covers 5 cells [(Raw1329.View.v0,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A212_0.sign
end Signed1329.Shared.D212
#print axioms Signed1329.Shared.D212.verified
namespace Raw1329.A213_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D213.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_66) aux0_875
end Raw1329.A213_0

namespace Signed1329.Shared.D213
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A213_0.sign
end Signed1329.Shared.D213
#print axioms Signed1329.Shared.D213.verified
namespace Raw1329.A214_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D214.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_62) aux0_875
end Raw1329.A214_0

namespace Signed1329.Shared.D214
theorem verified : Route.Covers 6 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A214_0.sign
end Signed1329.Shared.D214
#print axioms Signed1329.Shared.D214.verified
namespace Raw1329.A215_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v0
    (fun a b ↦ (Route.aux (Shared.D215.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask0]; exact r0_70) aux0_875
end Raw1329.A215_0

namespace Signed1329.Shared.D215
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v0)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A215_0.sign
end Signed1329.Shared.D215
#print axioms Signed1329.Shared.D215.verified
namespace Raw1329.A216_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D216.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_31) aux0_875
end Raw1329.A216_0

namespace Signed1329.Shared.D216
theorem verified : Route.Covers 7 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A216_0.sign
end Signed1329.Shared.D216
#print axioms Signed1329.Shared.D216.verified
namespace Raw1329.A217_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v0 View.v2
    (fun a b ↦ (Route.aux (Shared.D217.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask2]; exact r0_24) aux0_875
end Raw1329.A217_0

namespace Signed1329.Shared.D217
theorem verified : Route.Covers 8 cells [(Raw1329.View.v0,Raw1329.View.v2)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A217_0.sign
end Signed1329.Shared.D217
#print axioms Signed1329.Shared.D217.verified
namespace Raw1329.A218_0
open Signed1329
theorem aux0_875 : Segment.supported 2 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 2 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D218.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_30) aux0_875
end Raw1329.A218_0

namespace Signed1329.Shared.D218
theorem verified : Route.Covers 2 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A218_0.sign
end Signed1329.Shared.D218
#print axioms Signed1329.Shared.D218.verified
namespace Raw1329.A219_0
open Signed1329
theorem aux0_875 : Segment.supported 3 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 3 0 View.v0 View.v5
    (fun a b ↦ (Route.aux (Shared.D219.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask5]; exact r0_21) aux0_875
end Raw1329.A219_0

namespace Signed1329.Shared.D219
theorem verified : Route.Covers 3 cells [(Raw1329.View.v0,Raw1329.View.v5)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A219_0.sign
end Signed1329.Shared.D219
#print axioms Signed1329.Shared.D219.verified
