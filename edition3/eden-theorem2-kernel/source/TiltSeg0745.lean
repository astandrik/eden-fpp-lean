import TiltDB
import TiltImport
import Zone0372
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0745

private noncomputable def pk2980 : Packet EdenMoment.prices 2980 Bundle0372.v4 :=
  witness% EdenMoment.prices 2980 Zone372.valid4 Bundle0372.v4
private theorem check2980 : test 2980 Bundle0372.v4 (EdenMoment.prices 2980) pk2980.result = true := by decide +kernel
theorem ok2980 : Done EdenMoment.prices 2980 := ⟨Bundle0372.v4,pk2980,check2980⟩

private noncomputable def pk2981 : Packet EdenMoment.prices 2981 Bundle0372.v5 :=
  witness% EdenMoment.prices 2981 Zone372.valid5 Bundle0372.v5
private theorem check2981 : test 2981 Bundle0372.v5 (EdenMoment.prices 2981) pk2981.result = true := by decide +kernel
theorem ok2981 : Done EdenMoment.prices 2981 := ⟨Bundle0372.v5,pk2981,check2981⟩

private noncomputable def pk2982 : Packet EdenMoment.prices 2982 Bundle0372.v6 :=
  witness% EdenMoment.prices 2982 Zone372.valid6 Bundle0372.v6
private theorem check2982 : test 2982 Bundle0372.v6 (EdenMoment.prices 2982) pk2982.result = true := by decide +kernel
theorem ok2982 : Done EdenMoment.prices 2982 := ⟨Bundle0372.v6,pk2982,check2982⟩

private noncomputable def pk2983 : Packet EdenMoment.prices 2983 Bundle0372.v7 :=
  witness% EdenMoment.prices 2983 Zone372.valid7 Bundle0372.v7
private theorem check2983 : test 2983 Bundle0372.v7 (EdenMoment.prices 2983) pk2983.result = true := by decide +kernel
theorem ok2983 : Done EdenMoment.prices 2983 := ⟨Bundle0372.v7,pk2983,check2983⟩
theorem ready : Complete prices 2980 2984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2980) (EdenMoment.single ok2981)) (EdenMoment.merge (EdenMoment.single ok2982) (EdenMoment.single ok2983)))
end TiltSeg0745
#print axioms TiltSeg0745.ready
