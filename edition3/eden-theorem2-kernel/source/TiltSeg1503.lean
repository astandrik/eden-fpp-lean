import TiltDB
import TiltImport
import Zone0751
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1503

private noncomputable def pk6012 : Packet EdenMoment.prices 6012 Bundle0751.v4 :=
  witness% EdenMoment.prices 6012 Zone751.valid4 Bundle0751.v4
private theorem check6012 : test 6012 Bundle0751.v4 (EdenMoment.prices 6012) pk6012.result = true := by decide +kernel
theorem ok6012 : Done EdenMoment.prices 6012 := ⟨Bundle0751.v4,pk6012,check6012⟩

private noncomputable def pk6013 : Packet EdenMoment.prices 6013 Bundle0751.v5 :=
  witness% EdenMoment.prices 6013 Zone751.valid5 Bundle0751.v5
private theorem check6013 : test 6013 Bundle0751.v5 (EdenMoment.prices 6013) pk6013.result = true := by decide +kernel
theorem ok6013 : Done EdenMoment.prices 6013 := ⟨Bundle0751.v5,pk6013,check6013⟩

private noncomputable def pk6014 : Packet EdenMoment.prices 6014 Bundle0751.v6 :=
  witness% EdenMoment.prices 6014 Zone751.valid6 Bundle0751.v6
private theorem check6014 : test 6014 Bundle0751.v6 (EdenMoment.prices 6014) pk6014.result = true := by decide +kernel
theorem ok6014 : Done EdenMoment.prices 6014 := ⟨Bundle0751.v6,pk6014,check6014⟩

private noncomputable def pk6015 : Packet EdenMoment.prices 6015 Bundle0751.v7 :=
  witness% EdenMoment.prices 6015 Zone751.valid7 Bundle0751.v7
private theorem check6015 : test 6015 Bundle0751.v7 (EdenMoment.prices 6015) pk6015.result = true := by decide +kernel
theorem ok6015 : Done EdenMoment.prices 6015 := ⟨Bundle0751.v7,pk6015,check6015⟩
theorem ready : Complete prices 6012 6016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6012) (EdenMoment.single ok6013)) (EdenMoment.merge (EdenMoment.single ok6014) (EdenMoment.single ok6015)))
end TiltSeg1503
#print axioms TiltSeg1503.ready
