import TiltDB
import TiltImport
import Zone0510
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1021

private noncomputable def pk4084 : Packet EdenMoment.prices 4084 Bundle0510.v4 :=
  witness% EdenMoment.prices 4084 Zone510.valid4 Bundle0510.v4
private theorem check4084 : test 4084 Bundle0510.v4 (EdenMoment.prices 4084) pk4084.result = true := by decide +kernel
theorem ok4084 : Done EdenMoment.prices 4084 := ⟨Bundle0510.v4,pk4084,check4084⟩

private noncomputable def pk4085 : Packet EdenMoment.prices 4085 Bundle0510.v5 :=
  witness% EdenMoment.prices 4085 Zone510.valid5 Bundle0510.v5
private theorem check4085 : test 4085 Bundle0510.v5 (EdenMoment.prices 4085) pk4085.result = true := by decide +kernel
theorem ok4085 : Done EdenMoment.prices 4085 := ⟨Bundle0510.v5,pk4085,check4085⟩

private noncomputable def pk4086 : Packet EdenMoment.prices 4086 Bundle0510.v6 :=
  witness% EdenMoment.prices 4086 Zone510.valid6 Bundle0510.v6
private theorem check4086 : test 4086 Bundle0510.v6 (EdenMoment.prices 4086) pk4086.result = true := by decide +kernel
theorem ok4086 : Done EdenMoment.prices 4086 := ⟨Bundle0510.v6,pk4086,check4086⟩

private noncomputable def pk4087 : Packet EdenMoment.prices 4087 Bundle0510.v7 :=
  witness% EdenMoment.prices 4087 Zone510.valid7 Bundle0510.v7
private theorem check4087 : test 4087 Bundle0510.v7 (EdenMoment.prices 4087) pk4087.result = true := by decide +kernel
theorem ok4087 : Done EdenMoment.prices 4087 := ⟨Bundle0510.v7,pk4087,check4087⟩
theorem ready : Complete prices 4084 4088 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4084) (EdenMoment.single ok4085)) (EdenMoment.merge (EdenMoment.single ok4086) (EdenMoment.single ok4087)))
end TiltSeg1021
#print axioms TiltSeg1021.ready
