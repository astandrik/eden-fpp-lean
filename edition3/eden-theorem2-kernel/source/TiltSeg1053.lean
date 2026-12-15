import TiltDB
import TiltImport
import Zone0526
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1053

private noncomputable def pk4212 : Packet EdenMoment.prices 4212 Bundle0526.v4 :=
  witness% EdenMoment.prices 4212 Zone526.valid4 Bundle0526.v4
private theorem check4212 : test 4212 Bundle0526.v4 (EdenMoment.prices 4212) pk4212.result = true := by decide +kernel
theorem ok4212 : Done EdenMoment.prices 4212 := ⟨Bundle0526.v4,pk4212,check4212⟩

private noncomputable def pk4213 : Packet EdenMoment.prices 4213 Bundle0526.v5 :=
  witness% EdenMoment.prices 4213 Zone526.valid5 Bundle0526.v5
private theorem check4213 : test 4213 Bundle0526.v5 (EdenMoment.prices 4213) pk4213.result = true := by decide +kernel
theorem ok4213 : Done EdenMoment.prices 4213 := ⟨Bundle0526.v5,pk4213,check4213⟩

private noncomputable def pk4214 : Packet EdenMoment.prices 4214 Bundle0526.v6 :=
  witness% EdenMoment.prices 4214 Zone526.valid6 Bundle0526.v6
private theorem check4214 : test 4214 Bundle0526.v6 (EdenMoment.prices 4214) pk4214.result = true := by decide +kernel
theorem ok4214 : Done EdenMoment.prices 4214 := ⟨Bundle0526.v6,pk4214,check4214⟩

private noncomputable def pk4215 : Packet EdenMoment.prices 4215 Bundle0526.v7 :=
  witness% EdenMoment.prices 4215 Zone526.valid7 Bundle0526.v7
private theorem check4215 : test 4215 Bundle0526.v7 (EdenMoment.prices 4215) pk4215.result = true := by decide +kernel
theorem ok4215 : Done EdenMoment.prices 4215 := ⟨Bundle0526.v7,pk4215,check4215⟩
theorem ready : Complete prices 4212 4216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4212) (EdenMoment.single ok4213)) (EdenMoment.merge (EdenMoment.single ok4214) (EdenMoment.single ok4215)))
end TiltSeg1053
#print axioms TiltSeg1053.ready
