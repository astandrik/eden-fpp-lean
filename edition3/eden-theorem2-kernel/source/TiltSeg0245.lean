import TiltDB
import TiltImport
import Zone0122
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0245

private noncomputable def pk980 : Packet EdenMoment.prices 980 Bundle0122.v4 :=
  witness% EdenMoment.prices 980 Zone122.valid4 Bundle0122.v4
private theorem check980 : test 980 Bundle0122.v4 (EdenMoment.prices 980) pk980.result = true := by decide +kernel
theorem ok980 : Done EdenMoment.prices 980 := ⟨Bundle0122.v4,pk980,check980⟩

private noncomputable def pk981 : Packet EdenMoment.prices 981 Bundle0122.v5 :=
  witness% EdenMoment.prices 981 Zone122.valid5 Bundle0122.v5
private theorem check981 : test 981 Bundle0122.v5 (EdenMoment.prices 981) pk981.result = true := by decide +kernel
theorem ok981 : Done EdenMoment.prices 981 := ⟨Bundle0122.v5,pk981,check981⟩

private noncomputable def pk982 : Packet EdenMoment.prices 982 Bundle0122.v6 :=
  witness% EdenMoment.prices 982 Zone122.valid6 Bundle0122.v6
private theorem check982 : test 982 Bundle0122.v6 (EdenMoment.prices 982) pk982.result = true := by decide +kernel
theorem ok982 : Done EdenMoment.prices 982 := ⟨Bundle0122.v6,pk982,check982⟩

private noncomputable def pk983 : Packet EdenMoment.prices 983 Bundle0122.v7 :=
  witness% EdenMoment.prices 983 Zone122.valid7 Bundle0122.v7
private theorem check983 : test 983 Bundle0122.v7 (EdenMoment.prices 983) pk983.result = true := by decide +kernel
theorem ok983 : Done EdenMoment.prices 983 := ⟨Bundle0122.v7,pk983,check983⟩
theorem ready : Complete prices 980 984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok980) (EdenMoment.single ok981)) (EdenMoment.merge (EdenMoment.single ok982) (EdenMoment.single ok983)))
end TiltSeg0245
#print axioms TiltSeg0245.ready
