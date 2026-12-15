import TiltDB
import TiltImport
import Zone0497
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0995

private noncomputable def pk3980 : Packet EdenMoment.prices 3980 Bundle0497.v4 :=
  witness% EdenMoment.prices 3980 Zone497.valid4 Bundle0497.v4
private theorem check3980 : test 3980 Bundle0497.v4 (EdenMoment.prices 3980) pk3980.result = true := by decide +kernel
theorem ok3980 : Done EdenMoment.prices 3980 := ⟨Bundle0497.v4,pk3980,check3980⟩

private noncomputable def pk3981 : Packet EdenMoment.prices 3981 Bundle0497.v5 :=
  witness% EdenMoment.prices 3981 Zone497.valid5 Bundle0497.v5
private theorem check3981 : test 3981 Bundle0497.v5 (EdenMoment.prices 3981) pk3981.result = true := by decide +kernel
theorem ok3981 : Done EdenMoment.prices 3981 := ⟨Bundle0497.v5,pk3981,check3981⟩

private noncomputable def pk3982 : Packet EdenMoment.prices 3982 Bundle0497.v6 :=
  witness% EdenMoment.prices 3982 Zone497.valid6 Bundle0497.v6
private theorem check3982 : test 3982 Bundle0497.v6 (EdenMoment.prices 3982) pk3982.result = true := by decide +kernel
theorem ok3982 : Done EdenMoment.prices 3982 := ⟨Bundle0497.v6,pk3982,check3982⟩

private noncomputable def pk3983 : Packet EdenMoment.prices 3983 Bundle0497.v7 :=
  witness% EdenMoment.prices 3983 Zone497.valid7 Bundle0497.v7
private theorem check3983 : test 3983 Bundle0497.v7 (EdenMoment.prices 3983) pk3983.result = true := by decide +kernel
theorem ok3983 : Done EdenMoment.prices 3983 := ⟨Bundle0497.v7,pk3983,check3983⟩
theorem ready : Complete prices 3980 3984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3980) (EdenMoment.single ok3981)) (EdenMoment.merge (EdenMoment.single ok3982) (EdenMoment.single ok3983)))
end TiltSeg0995
#print axioms TiltSeg0995.ready
