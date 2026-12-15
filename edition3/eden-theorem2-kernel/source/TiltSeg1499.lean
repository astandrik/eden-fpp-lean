import TiltDB
import TiltImport
import Zone0749
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1499

private noncomputable def pk5996 : Packet EdenMoment.prices 5996 Bundle0749.v4 :=
  witness% EdenMoment.prices 5996 Zone749.valid4 Bundle0749.v4
private theorem check5996 : test 5996 Bundle0749.v4 (EdenMoment.prices 5996) pk5996.result = true := by decide +kernel
theorem ok5996 : Done EdenMoment.prices 5996 := ⟨Bundle0749.v4,pk5996,check5996⟩

private noncomputable def pk5997 : Packet EdenMoment.prices 5997 Bundle0749.v5 :=
  witness% EdenMoment.prices 5997 Zone749.valid5 Bundle0749.v5
private theorem check5997 : test 5997 Bundle0749.v5 (EdenMoment.prices 5997) pk5997.result = true := by decide +kernel
theorem ok5997 : Done EdenMoment.prices 5997 := ⟨Bundle0749.v5,pk5997,check5997⟩

private noncomputable def pk5998 : Packet EdenMoment.prices 5998 Bundle0749.v6 :=
  witness% EdenMoment.prices 5998 Zone749.valid6 Bundle0749.v6
private theorem check5998 : test 5998 Bundle0749.v6 (EdenMoment.prices 5998) pk5998.result = true := by decide +kernel
theorem ok5998 : Done EdenMoment.prices 5998 := ⟨Bundle0749.v6,pk5998,check5998⟩

private noncomputable def pk5999 : Packet EdenMoment.prices 5999 Bundle0749.v7 :=
  witness% EdenMoment.prices 5999 Zone749.valid7 Bundle0749.v7
private theorem check5999 : test 5999 Bundle0749.v7 (EdenMoment.prices 5999) pk5999.result = true := by decide +kernel
theorem ok5999 : Done EdenMoment.prices 5999 := ⟨Bundle0749.v7,pk5999,check5999⟩
theorem ready : Complete prices 5996 6000 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5996) (EdenMoment.single ok5997)) (EdenMoment.merge (EdenMoment.single ok5998) (EdenMoment.single ok5999)))
end TiltSeg1499
#print axioms TiltSeg1499.ready
