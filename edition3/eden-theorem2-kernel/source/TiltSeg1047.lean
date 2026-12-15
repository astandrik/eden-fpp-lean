import TiltDB
import TiltImport
import Zone0523
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1047

private noncomputable def pk4188 : Packet EdenMoment.prices 4188 Bundle0523.v4 :=
  witness% EdenMoment.prices 4188 Zone523.valid4 Bundle0523.v4
private theorem check4188 : test 4188 Bundle0523.v4 (EdenMoment.prices 4188) pk4188.result = true := by decide +kernel
theorem ok4188 : Done EdenMoment.prices 4188 := ⟨Bundle0523.v4,pk4188,check4188⟩

private noncomputable def pk4189 : Packet EdenMoment.prices 4189 Bundle0523.v5 :=
  witness% EdenMoment.prices 4189 Zone523.valid5 Bundle0523.v5
private theorem check4189 : test 4189 Bundle0523.v5 (EdenMoment.prices 4189) pk4189.result = true := by decide +kernel
theorem ok4189 : Done EdenMoment.prices 4189 := ⟨Bundle0523.v5,pk4189,check4189⟩

private noncomputable def pk4190 : Packet EdenMoment.prices 4190 Bundle0523.v6 :=
  witness% EdenMoment.prices 4190 Zone523.valid6 Bundle0523.v6
private theorem check4190 : test 4190 Bundle0523.v6 (EdenMoment.prices 4190) pk4190.result = true := by decide +kernel
theorem ok4190 : Done EdenMoment.prices 4190 := ⟨Bundle0523.v6,pk4190,check4190⟩

private noncomputable def pk4191 : Packet EdenMoment.prices 4191 Bundle0523.v7 :=
  witness% EdenMoment.prices 4191 Zone523.valid7 Bundle0523.v7
private theorem check4191 : test 4191 Bundle0523.v7 (EdenMoment.prices 4191) pk4191.result = true := by decide +kernel
theorem ok4191 : Done EdenMoment.prices 4191 := ⟨Bundle0523.v7,pk4191,check4191⟩
theorem ready : Complete prices 4188 4192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4188) (EdenMoment.single ok4189)) (EdenMoment.merge (EdenMoment.single ok4190) (EdenMoment.single ok4191)))
end TiltSeg1047
#print axioms TiltSeg1047.ready
