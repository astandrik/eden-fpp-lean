import TiltDB
import TiltImport
import Zone0009
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0019

private noncomputable def pk76 : Packet EdenMoment.prices 76 Bundle0009.v4 :=
  witness% EdenMoment.prices 76 Zone9.valid4 Bundle0009.v4
private theorem check76 : test 76 Bundle0009.v4 (EdenMoment.prices 76) pk76.result = true := by decide +kernel
theorem ok76 : Done EdenMoment.prices 76 := ⟨Bundle0009.v4,pk76,check76⟩

private noncomputable def pk77 : Packet EdenMoment.prices 77 Bundle0009.v5 :=
  witness% EdenMoment.prices 77 Zone9.valid5 Bundle0009.v5
private theorem check77 : test 77 Bundle0009.v5 (EdenMoment.prices 77) pk77.result = true := by decide +kernel
theorem ok77 : Done EdenMoment.prices 77 := ⟨Bundle0009.v5,pk77,check77⟩

private noncomputable def pk78 : Packet EdenMoment.prices 78 Bundle0009.v6 :=
  witness% EdenMoment.prices 78 Zone9.valid6 Bundle0009.v6
private theorem check78 : test 78 Bundle0009.v6 (EdenMoment.prices 78) pk78.result = true := by decide +kernel
theorem ok78 : Done EdenMoment.prices 78 := ⟨Bundle0009.v6,pk78,check78⟩

private noncomputable def pk79 : Packet EdenMoment.prices 79 Bundle0009.v7 :=
  witness% EdenMoment.prices 79 Zone9.valid7 Bundle0009.v7
private theorem check79 : test 79 Bundle0009.v7 (EdenMoment.prices 79) pk79.result = true := by decide +kernel
theorem ok79 : Done EdenMoment.prices 79 := ⟨Bundle0009.v7,pk79,check79⟩
theorem ready : Complete prices 76 80 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok76) (EdenMoment.single ok77)) (EdenMoment.merge (EdenMoment.single ok78) (EdenMoment.single ok79)))
end TiltSeg0019
#print axioms TiltSeg0019.ready
