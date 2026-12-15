import TiltDB
import TiltImport
import Zone0457
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0915

private noncomputable def pk3660 : Packet EdenMoment.prices 3660 Bundle0457.v4 :=
  witness% EdenMoment.prices 3660 Zone457.valid4 Bundle0457.v4
private theorem check3660 : test 3660 Bundle0457.v4 (EdenMoment.prices 3660) pk3660.result = true := by decide +kernel
theorem ok3660 : Done EdenMoment.prices 3660 := ⟨Bundle0457.v4,pk3660,check3660⟩

private noncomputable def pk3661 : Packet EdenMoment.prices 3661 Bundle0457.v5 :=
  witness% EdenMoment.prices 3661 Zone457.valid5 Bundle0457.v5
private theorem check3661 : test 3661 Bundle0457.v5 (EdenMoment.prices 3661) pk3661.result = true := by decide +kernel
theorem ok3661 : Done EdenMoment.prices 3661 := ⟨Bundle0457.v5,pk3661,check3661⟩

private noncomputable def pk3662 : Packet EdenMoment.prices 3662 Bundle0457.v6 :=
  witness% EdenMoment.prices 3662 Zone457.valid6 Bundle0457.v6
private theorem check3662 : test 3662 Bundle0457.v6 (EdenMoment.prices 3662) pk3662.result = true := by decide +kernel
theorem ok3662 : Done EdenMoment.prices 3662 := ⟨Bundle0457.v6,pk3662,check3662⟩

private noncomputable def pk3663 : Packet EdenMoment.prices 3663 Bundle0457.v7 :=
  witness% EdenMoment.prices 3663 Zone457.valid7 Bundle0457.v7
private theorem check3663 : test 3663 Bundle0457.v7 (EdenMoment.prices 3663) pk3663.result = true := by decide +kernel
theorem ok3663 : Done EdenMoment.prices 3663 := ⟨Bundle0457.v7,pk3663,check3663⟩
theorem ready : Complete prices 3660 3664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3660) (EdenMoment.single ok3661)) (EdenMoment.merge (EdenMoment.single ok3662) (EdenMoment.single ok3663)))
end TiltSeg0915
#print axioms TiltSeg0915.ready
