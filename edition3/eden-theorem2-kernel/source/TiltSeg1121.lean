import TiltDB
import TiltImport
import Zone0560
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1121

private noncomputable def pk4484 : Packet EdenMoment.prices 4484 Bundle0560.v4 :=
  witness% EdenMoment.prices 4484 Zone560.valid4 Bundle0560.v4
private theorem check4484 : test 4484 Bundle0560.v4 (EdenMoment.prices 4484) pk4484.result = true := by decide +kernel
theorem ok4484 : Done EdenMoment.prices 4484 := ⟨Bundle0560.v4,pk4484,check4484⟩

private noncomputable def pk4485 : Packet EdenMoment.prices 4485 Bundle0560.v5 :=
  witness% EdenMoment.prices 4485 Zone560.valid5 Bundle0560.v5
private theorem check4485 : test 4485 Bundle0560.v5 (EdenMoment.prices 4485) pk4485.result = true := by decide +kernel
theorem ok4485 : Done EdenMoment.prices 4485 := ⟨Bundle0560.v5,pk4485,check4485⟩

private noncomputable def pk4486 : Packet EdenMoment.prices 4486 Bundle0560.v6 :=
  witness% EdenMoment.prices 4486 Zone560.valid6 Bundle0560.v6
private theorem check4486 : test 4486 Bundle0560.v6 (EdenMoment.prices 4486) pk4486.result = true := by decide +kernel
theorem ok4486 : Done EdenMoment.prices 4486 := ⟨Bundle0560.v6,pk4486,check4486⟩

private noncomputable def pk4487 : Packet EdenMoment.prices 4487 Bundle0560.v7 :=
  witness% EdenMoment.prices 4487 Zone560.valid7 Bundle0560.v7
private theorem check4487 : test 4487 Bundle0560.v7 (EdenMoment.prices 4487) pk4487.result = true := by decide +kernel
theorem ok4487 : Done EdenMoment.prices 4487 := ⟨Bundle0560.v7,pk4487,check4487⟩
theorem ready : Complete prices 4484 4488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4484) (EdenMoment.single ok4485)) (EdenMoment.merge (EdenMoment.single ok4486) (EdenMoment.single ok4487)))
end TiltSeg1121
#print axioms TiltSeg1121.ready
