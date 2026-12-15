import TiltDB
import TiltImport
import Zone0614
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1228

private noncomputable def pk4912 : Packet EdenMoment.prices 4912 Bundle0614.v0 :=
  witness% EdenMoment.prices 4912 Zone614.valid0 Bundle0614.v0
private theorem check4912 : test 4912 Bundle0614.v0 (EdenMoment.prices 4912) pk4912.result = true := by decide +kernel
theorem ok4912 : Done EdenMoment.prices 4912 := ⟨Bundle0614.v0,pk4912,check4912⟩

private noncomputable def pk4913 : Packet EdenMoment.prices 4913 Bundle0614.v1 :=
  witness% EdenMoment.prices 4913 Zone614.valid1 Bundle0614.v1
private theorem check4913 : test 4913 Bundle0614.v1 (EdenMoment.prices 4913) pk4913.result = true := by decide +kernel
theorem ok4913 : Done EdenMoment.prices 4913 := ⟨Bundle0614.v1,pk4913,check4913⟩

private noncomputable def pk4914 : Packet EdenMoment.prices 4914 Bundle0614.v2 :=
  witness% EdenMoment.prices 4914 Zone614.valid2 Bundle0614.v2
private theorem check4914 : test 4914 Bundle0614.v2 (EdenMoment.prices 4914) pk4914.result = true := by decide +kernel
theorem ok4914 : Done EdenMoment.prices 4914 := ⟨Bundle0614.v2,pk4914,check4914⟩

private noncomputable def pk4915 : Packet EdenMoment.prices 4915 Bundle0614.v3 :=
  witness% EdenMoment.prices 4915 Zone614.valid3 Bundle0614.v3
private theorem check4915 : test 4915 Bundle0614.v3 (EdenMoment.prices 4915) pk4915.result = true := by decide +kernel
theorem ok4915 : Done EdenMoment.prices 4915 := ⟨Bundle0614.v3,pk4915,check4915⟩
theorem ready : Complete prices 4912 4916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4912) (EdenMoment.single ok4913)) (EdenMoment.merge (EdenMoment.single ok4914) (EdenMoment.single ok4915)))
end TiltSeg1228
#print axioms TiltSeg1228.ready
