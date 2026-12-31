import X7BookComplete
import X7Route
import X7Numeric200R0
import X7Numeric201R0
import X7Numeric202R0
import X7Numeric203R0
import X7Numeric203R1
import X7Numeric204R0
import X7Numeric205R0
import X7Numeric206R0
import X7Numeric207R0
import X7Numeric208R0
import X7Numeric209R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A200_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v5 View.v3
    (fun a b ↦ (Route.aux (Shared.D200.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_29) aux0_875
end Raw1329.A200_0

namespace Signed1329.Shared.D200
theorem verified : Route.Covers 0 cells [(Raw1329.View.v5,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A200_0.sign
end Signed1329.Shared.D200
#print axioms Signed1329.Shared.D200.verified
namespace Raw1329.A201_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v6 View.v3
    (fun a b ↦ (Route.aux (Shared.D201.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_30) aux0_875
end Raw1329.A201_0

namespace Signed1329.Shared.D201
theorem verified : Route.Covers 0 cells [(Raw1329.View.v6,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A201_0.sign
end Signed1329.Shared.D201
#print axioms Signed1329.Shared.D201.verified
namespace Raw1329.A202_0
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v7 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask7]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v7 View.v3
    (fun a b ↦ (Route.aux (Shared.D202.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_14) aux0_875
end Raw1329.A202_0

namespace Signed1329.Shared.D202
theorem verified : Route.Covers 0 cells [(Raw1329.View.v7,Raw1329.View.v3)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A202_0.sign
end Signed1329.Shared.D202
#print axioms Signed1329.Shared.D202.verified
namespace Raw1329.A203_0
open Signed1329
theorem aux0_437 : Segment.supported 0 View.v17 entry 0 437 :=
  Segment.checked Stone.valid0_437 _ _ (by decide) (by decide) entry (by decide) costpart0_437
    (by rw [View.mask17]; exact part0_437x0_159)
theorem aux437_438 : Segment.supported 0 View.v17 entry 437 438 :=
  Segment.checked Stone.valid437_438 _ _ (by decide) (by decide) entry (by decide) costpart437_438
    (by rw [View.mask17]; exact part437_438x0_159)
theorem aux0_875 : Segment.supported 0 View.v17 entry 0 875 :=
  Segment.join (m := 437) (n := 438) aux0_437 aux437_438
theorem sign : Ray.reduced 0 0 View.v17 View.v3
    (fun a b ↦ (Route.aux (Shared.D203.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask3]; exact r0_112) aux0_875
end Raw1329.A203_0
namespace Raw1329.A203_1
open Signed1329
theorem aux0_875 : Segment.supported 0 View.v21 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask21]; exact part0_875x0_159)
theorem sign : Ray.reduced 0 0 View.v21 View.v17
    (fun a b ↦ (Route.aux (Shared.D203.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_29) aux0_875
end Raw1329.A203_1

namespace Signed1329.Shared.D203
theorem verified : Route.Covers 0 cells [(Raw1329.View.v17,Raw1329.View.v3),(Raw1329.View.v21,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl
  · exact Raw1329.A203_0.sign
  · exact Raw1329.A203_1.sign
end Signed1329.Shared.D203
#print axioms Signed1329.Shared.D203.verified
namespace Raw1329.A204_0
open Signed1329
theorem aux0_875 : Segment.supported 20 View.v0 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask0]; exact part0_875x0_159)
theorem sign : Ray.reduced 20 0 View.v0 View.v22
    (fun a b ↦ (Route.aux (Shared.D204.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_30) aux0_875
end Raw1329.A204_0

namespace Signed1329.Shared.D204
theorem verified : Route.Covers 20 cells [(Raw1329.View.v0,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A204_0.sign
end Signed1329.Shared.D204
#print axioms Signed1329.Shared.D204.verified
namespace Raw1329.A205_0
open Signed1329
theorem aux0_875 : Segment.supported 12 View.v16 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask16]; exact part0_875x0_159)
theorem sign : Ray.reduced 12 0 View.v16 View.v22
    (fun a b ↦ (Route.aux (Shared.D205.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_31) aux0_875
end Raw1329.A205_0

namespace Signed1329.Shared.D205
theorem verified : Route.Covers 12 cells [(Raw1329.View.v16,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A205_0.sign
end Signed1329.Shared.D205
#print axioms Signed1329.Shared.D205.verified
namespace Raw1329.A206_0
open Signed1329
theorem aux0_875 : Segment.supported 10 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 10 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D206.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_26) aux0_875
end Raw1329.A206_0

namespace Signed1329.Shared.D206
theorem verified : Route.Covers 10 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A206_0.sign
end Signed1329.Shared.D206
#print axioms Signed1329.Shared.D206.verified
namespace Raw1329.A207_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v1 View.v22
    (fun a b ↦ (Route.aux (Shared.D207.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_32) aux0_875
end Raw1329.A207_0

namespace Signed1329.Shared.D207
theorem verified : Route.Covers 9 cells [(Raw1329.View.v1,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A207_0.sign
end Signed1329.Shared.D207
#print axioms Signed1329.Shared.D207.verified
namespace Raw1329.A208_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v5 View.v22
    (fun a b ↦ (Route.aux (Shared.D208.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_27) aux0_875
end Raw1329.A208_0

namespace Signed1329.Shared.D208
theorem verified : Route.Covers 9 cells [(Raw1329.View.v5,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A208_0.sign
end Signed1329.Shared.D208
#print axioms Signed1329.Shared.D208.verified
namespace Raw1329.A209_0
open Signed1329
theorem aux0_875 : Segment.supported 9 View.v6 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask6]; exact part0_875x0_159)
theorem sign : Ray.reduced 9 0 View.v6 View.v22
    (fun a b ↦ (Route.aux (Shared.D209.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask22]; exact r0_33) aux0_875
end Raw1329.A209_0

namespace Signed1329.Shared.D209
theorem verified : Route.Covers 9 cells [(Raw1329.View.v6,Raw1329.View.v22)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A209_0.sign
end Signed1329.Shared.D209
#print axioms Signed1329.Shared.D209.verified
