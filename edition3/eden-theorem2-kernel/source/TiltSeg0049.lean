import TiltDB
import TiltImport
import Zone0024
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0049

private noncomputable def pk196 : Packet EdenMoment.prices 196 Bundle0024.v4 :=
  witness% EdenMoment.prices 196 Zone24.valid4 Bundle0024.v4
private theorem check196 : test 196 Bundle0024.v4 (EdenMoment.prices 196) pk196.result = true := by decide +kernel
theorem ok196 : Done EdenMoment.prices 196 := ⟨Bundle0024.v4,pk196,check196⟩

private noncomputable def pk197 : Packet EdenMoment.prices 197 Bundle0024.v5 :=
  witness% EdenMoment.prices 197 Zone24.valid5 Bundle0024.v5
private theorem check197 : test 197 Bundle0024.v5 (EdenMoment.prices 197) pk197.result = true := by decide +kernel
theorem ok197 : Done EdenMoment.prices 197 := ⟨Bundle0024.v5,pk197,check197⟩

private noncomputable def pk198 : Packet EdenMoment.prices 198 Bundle0024.v6 :=
  witness% EdenMoment.prices 198 Zone24.valid6 Bundle0024.v6
private theorem check198 : test 198 Bundle0024.v6 (EdenMoment.prices 198) pk198.result = true := by decide +kernel
theorem ok198 : Done EdenMoment.prices 198 := ⟨Bundle0024.v6,pk198,check198⟩

private noncomputable def pk199 : Packet EdenMoment.prices 199 Bundle0024.v7 :=
  witness% EdenMoment.prices 199 Zone24.valid7 Bundle0024.v7
private theorem check199 : test 199 Bundle0024.v7 (EdenMoment.prices 199) pk199.result = true := by decide +kernel
theorem ok199 : Done EdenMoment.prices 199 := ⟨Bundle0024.v7,pk199,check199⟩
theorem ready : Complete prices 196 200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok196) (EdenMoment.single ok197)) (EdenMoment.merge (EdenMoment.single ok198) (EdenMoment.single ok199)))
end TiltSeg0049
#print axioms TiltSeg0049.ready
