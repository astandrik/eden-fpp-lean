import TiltDB
import TiltImport
import Zone0030
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0060

private noncomputable def pk240 : Packet EdenMoment.prices 240 Bundle0030.v0 :=
  witness% EdenMoment.prices 240 Zone30.valid0 Bundle0030.v0
private theorem check240 : test 240 Bundle0030.v0 (EdenMoment.prices 240) pk240.result = true := by decide +kernel
theorem ok240 : Done EdenMoment.prices 240 := ⟨Bundle0030.v0,pk240,check240⟩

private noncomputable def pk241 : Packet EdenMoment.prices 241 Bundle0030.v1 :=
  witness% EdenMoment.prices 241 Zone30.valid1 Bundle0030.v1
private theorem check241 : test 241 Bundle0030.v1 (EdenMoment.prices 241) pk241.result = true := by decide +kernel
theorem ok241 : Done EdenMoment.prices 241 := ⟨Bundle0030.v1,pk241,check241⟩

private noncomputable def pk242 : Packet EdenMoment.prices 242 Bundle0030.v2 :=
  witness% EdenMoment.prices 242 Zone30.valid2 Bundle0030.v2
private theorem check242 : test 242 Bundle0030.v2 (EdenMoment.prices 242) pk242.result = true := by decide +kernel
theorem ok242 : Done EdenMoment.prices 242 := ⟨Bundle0030.v2,pk242,check242⟩

private noncomputable def pk243 : Packet EdenMoment.prices 243 Bundle0030.v3 :=
  witness% EdenMoment.prices 243 Zone30.valid3 Bundle0030.v3
private theorem check243 : test 243 Bundle0030.v3 (EdenMoment.prices 243) pk243.result = true := by decide +kernel
theorem ok243 : Done EdenMoment.prices 243 := ⟨Bundle0030.v3,pk243,check243⟩
theorem ready : Complete prices 240 244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok240) (EdenMoment.single ok241)) (EdenMoment.merge (EdenMoment.single ok242) (EdenMoment.single ok243)))
end TiltSeg0060
#print axioms TiltSeg0060.ready
