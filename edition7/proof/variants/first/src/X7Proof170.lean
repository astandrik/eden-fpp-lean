import X7BookComplete
import X7Route
import X7Numeric170R0
import X7Numeric171R0
import X7Numeric172R0
import X7Numeric173R0
import X7Numeric174R0
import X7Numeric175R0
import X7Numeric176R0
import X7Numeric177R0
import X7Numeric178R0
import X7Numeric179R0
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 6000000
namespace Raw1329.A170_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v8 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask8]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v8 View.v17
    (fun a b ↦ (Route.aux (Shared.D170.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A170_0

namespace Signed1329.Shared.D170
theorem verified : Route.Covers 6 cells [(Raw1329.View.v8,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A170_0.sign
end Signed1329.Shared.D170
#print axioms Signed1329.Shared.D170.verified
namespace Raw1329.A171_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D171.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_47) aux0_875
end Raw1329.A171_0

namespace Signed1329.Shared.D171
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A171_0.sign
end Signed1329.Shared.D171
#print axioms Signed1329.Shared.D171.verified
namespace Raw1329.A172_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D172.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_44) aux0_875
end Raw1329.A172_0

namespace Signed1329.Shared.D172
theorem verified : Route.Covers 6 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A172_0.sign
end Signed1329.Shared.D172
#print axioms Signed1329.Shared.D172.verified
namespace Raw1329.A173_0
open Signed1329
theorem aux0_875 : Segment.supported 6 View.v9 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask9]; exact part0_875x0_159)
theorem sign : Ray.reduced 6 0 View.v9 View.v17
    (fun a b ↦ (Route.aux (Shared.D173.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A173_0

namespace Signed1329.Shared.D173
theorem verified : Route.Covers 6 cells [(Raw1329.View.v9,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A173_0.sign
end Signed1329.Shared.D173
#print axioms Signed1329.Shared.D173.verified
namespace Raw1329.A174_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D174.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_45) aux0_875
end Raw1329.A174_0

namespace Signed1329.Shared.D174
theorem verified : Route.Covers 5 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A174_0.sign
end Signed1329.Shared.D174
#print axioms Signed1329.Shared.D174.verified
namespace Raw1329.A175_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v3 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask3]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v3 View.v17
    (fun a b ↦ (Route.aux (Shared.D175.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_42) aux0_875
end Raw1329.A175_0

namespace Signed1329.Shared.D175
theorem verified : Route.Covers 5 cells [(Raw1329.View.v3,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A175_0.sign
end Signed1329.Shared.D175
#print axioms Signed1329.Shared.D175.verified
namespace Raw1329.A176_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D176.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_41) aux0_875
end Raw1329.A176_0

namespace Signed1329.Shared.D176
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A176_0.sign
end Signed1329.Shared.D176
#print axioms Signed1329.Shared.D176.verified
namespace Raw1329.A177_0
open Signed1329
theorem aux0_875 : Segment.supported 5 View.v4 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask4]; exact part0_875x0_159)
theorem sign : Ray.reduced 5 0 View.v4 View.v17
    (fun a b ↦ (Route.aux (Shared.D177.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_48) aux0_875
end Raw1329.A177_0

namespace Signed1329.Shared.D177
theorem verified : Route.Covers 5 cells [(Raw1329.View.v4,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A177_0.sign
end Signed1329.Shared.D177
#print axioms Signed1329.Shared.D177.verified
namespace Raw1329.A178_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v1 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask1]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v1 View.v17
    (fun a b ↦ (Route.aux (Shared.D178.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_41) aux0_875
end Raw1329.A178_0

namespace Signed1329.Shared.D178
theorem verified : Route.Covers 4 cells [(Raw1329.View.v1,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A178_0.sign
end Signed1329.Shared.D178
#print axioms Signed1329.Shared.D178.verified
namespace Raw1329.A179_0
open Signed1329
theorem aux0_875 : Segment.supported 4 View.v5 entry 0 875 :=
  Segment.checked Stone.valid _ _ (by decide) (by decide) entry (by decide) costpart0_875
    (by rw [View.mask5]; exact part0_875x0_159)
theorem sign : Ray.reduced 4 0 View.v5 View.v17
    (fun a b ↦ (Route.aux (Shared.D179.cells)).record b a) :=
  Segment.finish Stone.valid _ _ _ entry
    (by rw [View.mask17]; exact r0_33) aux0_875
end Raw1329.A179_0

namespace Signed1329.Shared.D179
theorem verified : Route.Covers 4 cells [(Raw1329.View.v5,Raw1329.View.v17)] := by
  intro b hb
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl
  · exact Raw1329.A179_0.sign
end Signed1329.Shared.D179
#print axioms Signed1329.Shared.D179.verified
