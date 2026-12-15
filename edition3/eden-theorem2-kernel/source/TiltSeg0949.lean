import TiltDB
import TiltImport
import Zone0474
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0949

private noncomputable def pk3796 : Packet EdenMoment.prices 3796 Bundle0474.v4 :=
  witness% EdenMoment.prices 3796 Zone474.valid4 Bundle0474.v4
private theorem check3796 : test 3796 Bundle0474.v4 (EdenMoment.prices 3796) pk3796.result = true := by decide +kernel
theorem ok3796 : Done EdenMoment.prices 3796 := ⟨Bundle0474.v4,pk3796,check3796⟩

private noncomputable def pk3797 : Packet EdenMoment.prices 3797 Bundle0474.v5 :=
  witness% EdenMoment.prices 3797 Zone474.valid5 Bundle0474.v5
private theorem check3797 : test 3797 Bundle0474.v5 (EdenMoment.prices 3797) pk3797.result = true := by decide +kernel
theorem ok3797 : Done EdenMoment.prices 3797 := ⟨Bundle0474.v5,pk3797,check3797⟩

private noncomputable def pk3798 : Packet EdenMoment.prices 3798 Bundle0474.v6 :=
  witness% EdenMoment.prices 3798 Zone474.valid6 Bundle0474.v6
private theorem check3798 : test 3798 Bundle0474.v6 (EdenMoment.prices 3798) pk3798.result = true := by decide +kernel
theorem ok3798 : Done EdenMoment.prices 3798 := ⟨Bundle0474.v6,pk3798,check3798⟩

private noncomputable def pk3799 : Packet EdenMoment.prices 3799 Bundle0474.v7 :=
  witness% EdenMoment.prices 3799 Zone474.valid7 Bundle0474.v7
private theorem check3799 : test 3799 Bundle0474.v7 (EdenMoment.prices 3799) pk3799.result = true := by decide +kernel
theorem ok3799 : Done EdenMoment.prices 3799 := ⟨Bundle0474.v7,pk3799,check3799⟩
theorem ready : Complete prices 3796 3800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3796) (EdenMoment.single ok3797)) (EdenMoment.merge (EdenMoment.single ok3798) (EdenMoment.single ok3799)))
end TiltSeg0949
#print axioms TiltSeg0949.ready
