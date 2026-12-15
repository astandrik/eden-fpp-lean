import TiltDB
import TiltImport
import Zone0805
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1611

private noncomputable def pk6444 : Packet EdenMoment.prices 6444 Bundle0805.v4 :=
  witness% EdenMoment.prices 6444 Zone805.valid4 Bundle0805.v4
private theorem check6444 : test 6444 Bundle0805.v4 (EdenMoment.prices 6444) pk6444.result = true := by decide +kernel
theorem ok6444 : Done EdenMoment.prices 6444 := ⟨Bundle0805.v4,pk6444,check6444⟩

private noncomputable def pk6445 : Packet EdenMoment.prices 6445 Bundle0805.v5 :=
  witness% EdenMoment.prices 6445 Zone805.valid5 Bundle0805.v5
private theorem check6445 : test 6445 Bundle0805.v5 (EdenMoment.prices 6445) pk6445.result = true := by decide +kernel
theorem ok6445 : Done EdenMoment.prices 6445 := ⟨Bundle0805.v5,pk6445,check6445⟩

private noncomputable def pk6446 : Packet EdenMoment.prices 6446 Bundle0805.v6 :=
  witness% EdenMoment.prices 6446 Zone805.valid6 Bundle0805.v6
private theorem check6446 : test 6446 Bundle0805.v6 (EdenMoment.prices 6446) pk6446.result = true := by decide +kernel
theorem ok6446 : Done EdenMoment.prices 6446 := ⟨Bundle0805.v6,pk6446,check6446⟩

private noncomputable def pk6447 : Packet EdenMoment.prices 6447 Bundle0805.v7 :=
  witness% EdenMoment.prices 6447 Zone805.valid7 Bundle0805.v7
private theorem check6447 : test 6447 Bundle0805.v7 (EdenMoment.prices 6447) pk6447.result = true := by decide +kernel
theorem ok6447 : Done EdenMoment.prices 6447 := ⟨Bundle0805.v7,pk6447,check6447⟩
theorem ready : Complete prices 6444 6448 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6444) (EdenMoment.single ok6445)) (EdenMoment.merge (EdenMoment.single ok6446) (EdenMoment.single ok6447)))
end TiltSeg1611
#print axioms TiltSeg1611.ready
