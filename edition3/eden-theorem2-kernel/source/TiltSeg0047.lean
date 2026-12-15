import TiltDB
import TiltImport
import Zone0023
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0047

private noncomputable def pk188 : Packet EdenMoment.prices 188 Bundle0023.v4 :=
  witness% EdenMoment.prices 188 Zone23.valid4 Bundle0023.v4
private theorem check188 : test 188 Bundle0023.v4 (EdenMoment.prices 188) pk188.result = true := by decide +kernel
theorem ok188 : Done EdenMoment.prices 188 := ⟨Bundle0023.v4,pk188,check188⟩

private noncomputable def pk189 : Packet EdenMoment.prices 189 Bundle0023.v5 :=
  witness% EdenMoment.prices 189 Zone23.valid5 Bundle0023.v5
private theorem check189 : test 189 Bundle0023.v5 (EdenMoment.prices 189) pk189.result = true := by decide +kernel
theorem ok189 : Done EdenMoment.prices 189 := ⟨Bundle0023.v5,pk189,check189⟩

private noncomputable def pk190 : Packet EdenMoment.prices 190 Bundle0023.v6 :=
  witness% EdenMoment.prices 190 Zone23.valid6 Bundle0023.v6
private theorem check190 : test 190 Bundle0023.v6 (EdenMoment.prices 190) pk190.result = true := by decide +kernel
theorem ok190 : Done EdenMoment.prices 190 := ⟨Bundle0023.v6,pk190,check190⟩

private noncomputable def pk191 : Packet EdenMoment.prices 191 Bundle0023.v7 :=
  witness% EdenMoment.prices 191 Zone23.valid7 Bundle0023.v7
private theorem check191 : test 191 Bundle0023.v7 (EdenMoment.prices 191) pk191.result = true := by decide +kernel
theorem ok191 : Done EdenMoment.prices 191 := ⟨Bundle0023.v7,pk191,check191⟩
theorem ready : Complete prices 188 192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok188) (EdenMoment.single ok189)) (EdenMoment.merge (EdenMoment.single ok190) (EdenMoment.single ok191)))
end TiltSeg0047
#print axioms TiltSeg0047.ready
