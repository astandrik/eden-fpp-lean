import TiltDB
import TiltImport
import Zone0114
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0228

private noncomputable def pk912 : Packet EdenMoment.prices 912 Bundle0114.v0 :=
  witness% EdenMoment.prices 912 Zone114.valid0 Bundle0114.v0
private theorem check912 : test 912 Bundle0114.v0 (EdenMoment.prices 912) pk912.result = true := by decide +kernel
theorem ok912 : Done EdenMoment.prices 912 := ⟨Bundle0114.v0,pk912,check912⟩

private noncomputable def pk913 : Packet EdenMoment.prices 913 Bundle0114.v1 :=
  witness% EdenMoment.prices 913 Zone114.valid1 Bundle0114.v1
private theorem check913 : test 913 Bundle0114.v1 (EdenMoment.prices 913) pk913.result = true := by decide +kernel
theorem ok913 : Done EdenMoment.prices 913 := ⟨Bundle0114.v1,pk913,check913⟩

private noncomputable def pk914 : Packet EdenMoment.prices 914 Bundle0114.v2 :=
  witness% EdenMoment.prices 914 Zone114.valid2 Bundle0114.v2
private theorem check914 : test 914 Bundle0114.v2 (EdenMoment.prices 914) pk914.result = true := by decide +kernel
theorem ok914 : Done EdenMoment.prices 914 := ⟨Bundle0114.v2,pk914,check914⟩

private noncomputable def pk915 : Packet EdenMoment.prices 915 Bundle0114.v3 :=
  witness% EdenMoment.prices 915 Zone114.valid3 Bundle0114.v3
private theorem check915 : test 915 Bundle0114.v3 (EdenMoment.prices 915) pk915.result = true := by decide +kernel
theorem ok915 : Done EdenMoment.prices 915 := ⟨Bundle0114.v3,pk915,check915⟩
theorem ready : Complete prices 912 916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok912) (EdenMoment.single ok913)) (EdenMoment.merge (EdenMoment.single ok914) (EdenMoment.single ok915)))
end TiltSeg0228
#print axioms TiltSeg0228.ready
