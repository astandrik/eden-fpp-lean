import TiltDB
import TiltImport
import Zone0031
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0062

private noncomputable def pk248 : Packet EdenMoment.prices 248 Bundle0031.v0 :=
  witness% EdenMoment.prices 248 Zone31.valid0 Bundle0031.v0
private theorem check248 : test 248 Bundle0031.v0 (EdenMoment.prices 248) pk248.result = true := by decide +kernel
theorem ok248 : Done EdenMoment.prices 248 := ⟨Bundle0031.v0,pk248,check248⟩

private noncomputable def pk249 : Packet EdenMoment.prices 249 Bundle0031.v1 :=
  witness% EdenMoment.prices 249 Zone31.valid1 Bundle0031.v1
private theorem check249 : test 249 Bundle0031.v1 (EdenMoment.prices 249) pk249.result = true := by decide +kernel
theorem ok249 : Done EdenMoment.prices 249 := ⟨Bundle0031.v1,pk249,check249⟩

private noncomputable def pk250 : Packet EdenMoment.prices 250 Bundle0031.v2 :=
  witness% EdenMoment.prices 250 Zone31.valid2 Bundle0031.v2
private theorem check250 : test 250 Bundle0031.v2 (EdenMoment.prices 250) pk250.result = true := by decide +kernel
theorem ok250 : Done EdenMoment.prices 250 := ⟨Bundle0031.v2,pk250,check250⟩

private noncomputable def pk251 : Packet EdenMoment.prices 251 Bundle0031.v3 :=
  witness% EdenMoment.prices 251 Zone31.valid3 Bundle0031.v3
private theorem check251 : test 251 Bundle0031.v3 (EdenMoment.prices 251) pk251.result = true := by decide +kernel
theorem ok251 : Done EdenMoment.prices 251 := ⟨Bundle0031.v3,pk251,check251⟩
theorem ready : Complete prices 248 252 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok248) (EdenMoment.single ok249)) (EdenMoment.merge (EdenMoment.single ok250) (EdenMoment.single ok251)))
end TiltSeg0062
#print axioms TiltSeg0062.ready
