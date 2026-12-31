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
theorem aux0_875 : Segment.supported 9 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v7 View.v22
    (fun a b ↦ (Route.aux (Shared.D210.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_26) aux0_875
end Raw1329.A210_0

namespace Signed1329.Shared.D210
theorem verified : Route.Covers 9 cells [(Raw1329.View.v7,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A210_0.sign
end Signed1329.Shared.D210
#print axioms Signed1329.Shared.D210.verified
namespace Raw1329.A211_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v3 View.v22
    (fun a b ↦ (Route.aux (Shared.D211.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_34) aux0_875
end Raw1329.A211_0

namespace Signed1329.Shared.D211
theorem verified : Route.Covers 9 cells [(Raw1329.View.v3,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A211_0.sign
end Signed1329.Shared.D211
#print axioms Signed1329.Shared.D211.verified
namespace Raw1329.A212_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v3 View.v22
    (fun a b ↦ (Route.aux (Shared.D212.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_37) aux0_875
end Raw1329.A212_0

namespace Signed1329.Shared.D212
theorem verified : Route.Covers 9 cells [(Raw1329.View.v3,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A212_0.sign
end Signed1329.Shared.D212
#print axioms Signed1329.Shared.D212.verified
namespace Raw1329.A213_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v8 View.v22
    (fun a b ↦ (Route.aux (Shared.D213.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_27) aux0_875
end Raw1329.A213_0

namespace Signed1329.Shared.D213
theorem verified : Route.Covers 9 cells [(Raw1329.View.v8,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A213_0.sign
end Signed1329.Shared.D213
#print axioms Signed1329.Shared.D213.verified
namespace Raw1329.A214_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v4 View.v22
    (fun a b ↦ (Route.aux (Shared.D214.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_37) aux0_875
end Raw1329.A214_0

namespace Signed1329.Shared.D214
theorem verified : Route.Covers 9 cells [(Raw1329.View.v4,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A214_0.sign
end Signed1329.Shared.D214
#print axioms Signed1329.Shared.D214.verified
namespace Raw1329.A215_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v4 View.v22
    (fun a b ↦ (Route.aux (Shared.D215.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_33) aux0_875
end Raw1329.A215_0

namespace Signed1329.Shared.D215
theorem verified : Route.Covers 9 cells [(Raw1329.View.v4,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A215_0.sign
end Signed1329.Shared.D215
#print axioms Signed1329.Shared.D215.verified
namespace Raw1329.A216_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v9 View.v22
    (fun a b ↦ (Route.aux (Shared.D216.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_27) aux0_875
end Raw1329.A216_0

namespace Signed1329.Shared.D216
theorem verified : Route.Covers 9 cells [(Raw1329.View.v9,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A216_0.sign
end Signed1329.Shared.D216
#print axioms Signed1329.Shared.D216.verified
namespace Raw1329.A217_0
open Signed1329
theorem aux0_875 : Segment.supported 8 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 8 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D217.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_24) aux0_875
end Raw1329.A217_0

namespace Signed1329.Shared.D217
theorem verified : Route.Covers 8 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A217_0.sign
end Signed1329.Shared.D217
#print axioms Signed1329.Shared.D217.verified
namespace Raw1329.A218_0
open Signed1329
theorem aux0_875 : Segment.supported 7 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 7 0 View.v16 View.v22
    (fun a b ↦ (Route.aux (Shared.D218.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_37) aux0_875
end Raw1329.A218_0

namespace Signed1329.Shared.D218
theorem verified : Route.Covers 7 cells [(Raw1329.View.v16,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A218_0.sign
end Signed1329.Shared.D218
#print axioms Signed1329.Shared.D218.verified
namespace Raw1329.A219_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D219.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_29) aux0_875
end Raw1329.A219_0

namespace Signed1329.Shared.D219
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A219_0.sign
end Signed1329.Shared.D219
#print axioms Signed1329.Shared.D219.verified
