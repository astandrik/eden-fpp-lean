import TiltDB
import TiltImport
import Zone0126
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0252

private noncomputable def pk1008 : Packet EdenMoment.prices 1008 Bundle0126.v0 :=
  witness% EdenMoment.prices 1008 Zone126.valid0 Bundle0126.v0
private theorem check1008 : test 1008 Bundle0126.v0 (EdenMoment.prices 1008) pk1008.result = true := by decide +kernel
theorem ok1008 : Done EdenMoment.prices 1008 := ⟨Bundle0126.v0,pk1008,check1008⟩

private noncomputable def pk1009 : Packet EdenMoment.prices 1009 Bundle0126.v1 :=
  witness% EdenMoment.prices 1009 Zone126.valid1 Bundle0126.v1
private theorem check1009 : test 1009 Bundle0126.v1 (EdenMoment.prices 1009) pk1009.result = true := by decide +kernel
theorem ok1009 : Done EdenMoment.prices 1009 := ⟨Bundle0126.v1,pk1009,check1009⟩

private noncomputable def pk1010 : Packet EdenMoment.prices 1010 Bundle0126.v2 :=
  witness% EdenMoment.prices 1010 Zone126.valid2 Bundle0126.v2
private theorem check1010 : test 1010 Bundle0126.v2 (EdenMoment.prices 1010) pk1010.result = true := by decide +kernel
theorem ok1010 : Done EdenMoment.prices 1010 := ⟨Bundle0126.v2,pk1010,check1010⟩

private noncomputable def pk1011 : Packet EdenMoment.prices 1011 Bundle0126.v3 :=
  witness% EdenMoment.prices 1011 Zone126.valid3 Bundle0126.v3
private theorem check1011 : test 1011 Bundle0126.v3 (EdenMoment.prices 1011) pk1011.result = true := by decide +kernel
theorem ok1011 : Done EdenMoment.prices 1011 := ⟨Bundle0126.v3,pk1011,check1011⟩
theorem ready : Complete prices 1008 1012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1008) (EdenMoment.single ok1009)) (EdenMoment.merge (EdenMoment.single ok1010) (EdenMoment.single ok1011)))
end TiltSeg0252
#print axioms TiltSeg0252.ready
