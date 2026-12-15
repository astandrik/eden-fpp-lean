import TiltDB
import TiltImport
import Zone0530
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1060

private noncomputable def pk4240 : Packet EdenMoment.prices 4240 Bundle0530.v0 :=
  witness% EdenMoment.prices 4240 Zone530.valid0 Bundle0530.v0
private theorem check4240 : test 4240 Bundle0530.v0 (EdenMoment.prices 4240) pk4240.result = true := by decide +kernel
theorem ok4240 : Done EdenMoment.prices 4240 := ⟨Bundle0530.v0,pk4240,check4240⟩

private noncomputable def pk4241 : Packet EdenMoment.prices 4241 Bundle0530.v1 :=
  witness% EdenMoment.prices 4241 Zone530.valid1 Bundle0530.v1
private theorem check4241 : test 4241 Bundle0530.v1 (EdenMoment.prices 4241) pk4241.result = true := by decide +kernel
theorem ok4241 : Done EdenMoment.prices 4241 := ⟨Bundle0530.v1,pk4241,check4241⟩

private noncomputable def pk4242 : Packet EdenMoment.prices 4242 Bundle0530.v2 :=
  witness% EdenMoment.prices 4242 Zone530.valid2 Bundle0530.v2
private theorem check4242 : test 4242 Bundle0530.v2 (EdenMoment.prices 4242) pk4242.result = true := by decide +kernel
theorem ok4242 : Done EdenMoment.prices 4242 := ⟨Bundle0530.v2,pk4242,check4242⟩

private noncomputable def pk4243 : Packet EdenMoment.prices 4243 Bundle0530.v3 :=
  witness% EdenMoment.prices 4243 Zone530.valid3 Bundle0530.v3
private theorem check4243 : test 4243 Bundle0530.v3 (EdenMoment.prices 4243) pk4243.result = true := by decide +kernel
theorem ok4243 : Done EdenMoment.prices 4243 := ⟨Bundle0530.v3,pk4243,check4243⟩
theorem ready : Complete prices 4240 4244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4240) (EdenMoment.single ok4241)) (EdenMoment.merge (EdenMoment.single ok4242) (EdenMoment.single ok4243)))
end TiltSeg1060
#print axioms TiltSeg1060.ready
