import TiltDB
import TiltImport
import Zone0239
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0478

private noncomputable def pk1912 : Packet EdenMoment.prices 1912 Bundle0239.v0 :=
  witness% EdenMoment.prices 1912 Zone239.valid0 Bundle0239.v0
private theorem check1912 : test 1912 Bundle0239.v0 (EdenMoment.prices 1912) pk1912.result = true := by decide +kernel
theorem ok1912 : Done EdenMoment.prices 1912 := ⟨Bundle0239.v0,pk1912,check1912⟩

private noncomputable def pk1913 : Packet EdenMoment.prices 1913 Bundle0239.v1 :=
  witness% EdenMoment.prices 1913 Zone239.valid1 Bundle0239.v1
private theorem check1913 : test 1913 Bundle0239.v1 (EdenMoment.prices 1913) pk1913.result = true := by decide +kernel
theorem ok1913 : Done EdenMoment.prices 1913 := ⟨Bundle0239.v1,pk1913,check1913⟩

private noncomputable def pk1914 : Packet EdenMoment.prices 1914 Bundle0239.v2 :=
  witness% EdenMoment.prices 1914 Zone239.valid2 Bundle0239.v2
private theorem check1914 : test 1914 Bundle0239.v2 (EdenMoment.prices 1914) pk1914.result = true := by decide +kernel
theorem ok1914 : Done EdenMoment.prices 1914 := ⟨Bundle0239.v2,pk1914,check1914⟩

private noncomputable def pk1915 : Packet EdenMoment.prices 1915 Bundle0239.v3 :=
  witness% EdenMoment.prices 1915 Zone239.valid3 Bundle0239.v3
private theorem check1915 : test 1915 Bundle0239.v3 (EdenMoment.prices 1915) pk1915.result = true := by decide +kernel
theorem ok1915 : Done EdenMoment.prices 1915 := ⟨Bundle0239.v3,pk1915,check1915⟩
theorem ready : Complete prices 1912 1916 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1912) (EdenMoment.single ok1913)) (EdenMoment.merge (EdenMoment.single ok1914) (EdenMoment.single ok1915)))
end TiltSeg0478
#print axioms TiltSeg0478.ready
