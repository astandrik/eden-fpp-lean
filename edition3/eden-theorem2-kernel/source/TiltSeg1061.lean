import TiltDB
import TiltImport
import Zone0530
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1061

private noncomputable def pk4244 : Packet EdenMoment.prices 4244 Bundle0530.v4 :=
  witness% EdenMoment.prices 4244 Zone530.valid4 Bundle0530.v4
private theorem check4244 : test 4244 Bundle0530.v4 (EdenMoment.prices 4244) pk4244.result = true := by decide +kernel
theorem ok4244 : Done EdenMoment.prices 4244 := ⟨Bundle0530.v4,pk4244,check4244⟩

private noncomputable def pk4245 : Packet EdenMoment.prices 4245 Bundle0530.v5 :=
  witness% EdenMoment.prices 4245 Zone530.valid5 Bundle0530.v5
private theorem check4245 : test 4245 Bundle0530.v5 (EdenMoment.prices 4245) pk4245.result = true := by decide +kernel
theorem ok4245 : Done EdenMoment.prices 4245 := ⟨Bundle0530.v5,pk4245,check4245⟩

private noncomputable def pk4246 : Packet EdenMoment.prices 4246 Bundle0530.v6 :=
  witness% EdenMoment.prices 4246 Zone530.valid6 Bundle0530.v6
private theorem check4246 : test 4246 Bundle0530.v6 (EdenMoment.prices 4246) pk4246.result = true := by decide +kernel
theorem ok4246 : Done EdenMoment.prices 4246 := ⟨Bundle0530.v6,pk4246,check4246⟩

private noncomputable def pk4247 : Packet EdenMoment.prices 4247 Bundle0530.v7 :=
  witness% EdenMoment.prices 4247 Zone530.valid7 Bundle0530.v7
private theorem check4247 : test 4247 Bundle0530.v7 (EdenMoment.prices 4247) pk4247.result = true := by decide +kernel
theorem ok4247 : Done EdenMoment.prices 4247 := ⟨Bundle0530.v7,pk4247,check4247⟩
theorem ready : Complete prices 4244 4248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4244) (EdenMoment.single ok4245)) (EdenMoment.merge (EdenMoment.single ok4246) (EdenMoment.single ok4247)))
end TiltSeg1061
#print axioms TiltSeg1061.ready
