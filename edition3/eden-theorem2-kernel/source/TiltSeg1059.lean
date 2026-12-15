import TiltDB
import TiltImport
import Zone0529
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1059

private noncomputable def pk4236 : Packet EdenMoment.prices 4236 Bundle0529.v4 :=
  witness% EdenMoment.prices 4236 Zone529.valid4 Bundle0529.v4
private theorem check4236 : test 4236 Bundle0529.v4 (EdenMoment.prices 4236) pk4236.result = true := by decide +kernel
theorem ok4236 : Done EdenMoment.prices 4236 := ⟨Bundle0529.v4,pk4236,check4236⟩

private noncomputable def pk4237 : Packet EdenMoment.prices 4237 Bundle0529.v5 :=
  witness% EdenMoment.prices 4237 Zone529.valid5 Bundle0529.v5
private theorem check4237 : test 4237 Bundle0529.v5 (EdenMoment.prices 4237) pk4237.result = true := by decide +kernel
theorem ok4237 : Done EdenMoment.prices 4237 := ⟨Bundle0529.v5,pk4237,check4237⟩

private noncomputable def pk4238 : Packet EdenMoment.prices 4238 Bundle0529.v6 :=
  witness% EdenMoment.prices 4238 Zone529.valid6 Bundle0529.v6
private theorem check4238 : test 4238 Bundle0529.v6 (EdenMoment.prices 4238) pk4238.result = true := by decide +kernel
theorem ok4238 : Done EdenMoment.prices 4238 := ⟨Bundle0529.v6,pk4238,check4238⟩

private noncomputable def pk4239 : Packet EdenMoment.prices 4239 Bundle0529.v7 :=
  witness% EdenMoment.prices 4239 Zone529.valid7 Bundle0529.v7
private theorem check4239 : test 4239 Bundle0529.v7 (EdenMoment.prices 4239) pk4239.result = true := by decide +kernel
theorem ok4239 : Done EdenMoment.prices 4239 := ⟨Bundle0529.v7,pk4239,check4239⟩
theorem ready : Complete prices 4236 4240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4236) (EdenMoment.single ok4237)) (EdenMoment.merge (EdenMoment.single ok4238) (EdenMoment.single ok4239)))
end TiltSeg1059
#print axioms TiltSeg1059.ready
