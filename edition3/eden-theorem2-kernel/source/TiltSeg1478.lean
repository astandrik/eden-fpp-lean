import TiltDB
import TiltImport
import Zone0739
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1478

private noncomputable def pk5912 : Packet EdenMoment.prices 5912 Bundle0739.v0 :=
  witness% EdenMoment.prices 5912 Zone739.valid0 Bundle0739.v0
private theorem check5912 : test 5912 Bundle0739.v0 (EdenMoment.prices 5912) pk5912.result = true := by decide +kernel
theorem ok5912 : Done EdenMoment.prices 5912 := ⟨Bundle0739.v0,pk5912,check5912⟩

private noncomputable def pk5913 : Packet EdenMoment.prices 5913 Bundle0739.v1 :=
  witness% EdenMoment.prices 5913 Zone739.valid1 Bundle0739.v1
private theorem check5913 : test 5913 Bundle0739.v1 (EdenMoment.prices 5913) pk5913.result = true := by decide +kernel
theorem ok5913 : Done EdenMoment.prices 5913 := ⟨Bundle0739.v1,pk5913,check5913⟩

private noncomputable def pk5914 : Packet EdenMoment.prices 5914 Bundle0739.v2 :=
  witness% EdenMoment.prices 5914 Zone739.valid2 Bundle0739.v2
private theorem check5914 : test 5914 Bundle0739.v2 (EdenMoment.prices 5914) pk5914.result = true := by decide +kernel
theorem ok5914 : Done EdenMoment.prices 5914 := ⟨Bundle0739.v2,pk5914,check5914⟩

private noncomputable def pk5915 : Packet EdenMoment.prices 5915 Bundle0739.v3 :=
  witness% EdenMoment.prices 5915 Zone739.valid3 Bundle0739.v3
private theorem check5915 : test 5915 Bundle0739.v3 (EdenMoment.prices 5915) pk5915.result = true := by decide +kernel
theorem ok5915 : Done EdenMoment.prices 5915 := ⟨Bundle0739.v3,pk5915,check5915⟩
theorem ready : Complete prices 5912 5916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5912) (EdenMoment.single ok5913)) (EdenMoment.merge (EdenMoment.single ok5914) (EdenMoment.single ok5915)))
end TiltSeg1478
#print axioms TiltSeg1478.ready
