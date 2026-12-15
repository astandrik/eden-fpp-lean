import TiltDB
import TiltImport
import Zone0526
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1052

private noncomputable def pk4208 : Packet EdenMoment.prices 4208 Bundle0526.v0 :=
  witness% EdenMoment.prices 4208 Zone526.valid0 Bundle0526.v0
private theorem check4208 : test 4208 Bundle0526.v0 (EdenMoment.prices 4208) pk4208.result = true := by decide +kernel
theorem ok4208 : Done EdenMoment.prices 4208 := ⟨Bundle0526.v0,pk4208,check4208⟩

private noncomputable def pk4209 : Packet EdenMoment.prices 4209 Bundle0526.v1 :=
  witness% EdenMoment.prices 4209 Zone526.valid1 Bundle0526.v1
private theorem check4209 : test 4209 Bundle0526.v1 (EdenMoment.prices 4209) pk4209.result = true := by decide +kernel
theorem ok4209 : Done EdenMoment.prices 4209 := ⟨Bundle0526.v1,pk4209,check4209⟩

private noncomputable def pk4210 : Packet EdenMoment.prices 4210 Bundle0526.v2 :=
  witness% EdenMoment.prices 4210 Zone526.valid2 Bundle0526.v2
private theorem check4210 : test 4210 Bundle0526.v2 (EdenMoment.prices 4210) pk4210.result = true := by decide +kernel
theorem ok4210 : Done EdenMoment.prices 4210 := ⟨Bundle0526.v2,pk4210,check4210⟩

private noncomputable def pk4211 : Packet EdenMoment.prices 4211 Bundle0526.v3 :=
  witness% EdenMoment.prices 4211 Zone526.valid3 Bundle0526.v3
private theorem check4211 : test 4211 Bundle0526.v3 (EdenMoment.prices 4211) pk4211.result = true := by decide +kernel
theorem ok4211 : Done EdenMoment.prices 4211 := ⟨Bundle0526.v3,pk4211,check4211⟩
theorem ready : Complete prices 4208 4212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4208) (EdenMoment.single ok4209)) (EdenMoment.merge (EdenMoment.single ok4210) (EdenMoment.single ok4211)))
end TiltSeg1052
#print axioms TiltSeg1052.ready
