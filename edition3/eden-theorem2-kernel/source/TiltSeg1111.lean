import TiltDB
import TiltImport
import Zone0555
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1111

private noncomputable def pk4444 : Packet EdenMoment.prices 4444 Bundle0555.v4 :=
  witness% EdenMoment.prices 4444 Zone555.valid4 Bundle0555.v4
private theorem check4444 : test 4444 Bundle0555.v4 (EdenMoment.prices 4444) pk4444.result = true := by decide +kernel
theorem ok4444 : Done EdenMoment.prices 4444 := ⟨Bundle0555.v4,pk4444,check4444⟩

private noncomputable def pk4445 : Packet EdenMoment.prices 4445 Bundle0555.v5 :=
  witness% EdenMoment.prices 4445 Zone555.valid5 Bundle0555.v5
private theorem check4445 : test 4445 Bundle0555.v5 (EdenMoment.prices 4445) pk4445.result = true := by decide +kernel
theorem ok4445 : Done EdenMoment.prices 4445 := ⟨Bundle0555.v5,pk4445,check4445⟩

private noncomputable def pk4446 : Packet EdenMoment.prices 4446 Bundle0555.v6 :=
  witness% EdenMoment.prices 4446 Zone555.valid6 Bundle0555.v6
private theorem check4446 : test 4446 Bundle0555.v6 (EdenMoment.prices 4446) pk4446.result = true := by decide +kernel
theorem ok4446 : Done EdenMoment.prices 4446 := ⟨Bundle0555.v6,pk4446,check4446⟩

private noncomputable def pk4447 : Packet EdenMoment.prices 4447 Bundle0555.v7 :=
  witness% EdenMoment.prices 4447 Zone555.valid7 Bundle0555.v7
private theorem check4447 : test 4447 Bundle0555.v7 (EdenMoment.prices 4447) pk4447.result = true := by decide +kernel
theorem ok4447 : Done EdenMoment.prices 4447 := ⟨Bundle0555.v7,pk4447,check4447⟩
theorem ready : Complete prices 4444 4448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4444) (EdenMoment.single ok4445)) (EdenMoment.merge (EdenMoment.single ok4446) (EdenMoment.single ok4447)))
end TiltSeg1111
#print axioms TiltSeg1111.ready
