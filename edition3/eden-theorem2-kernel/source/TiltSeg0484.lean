import TiltDB
import TiltImport
import Zone0242
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0484

private noncomputable def pk1936 : Packet EdenMoment.prices 1936 Bundle0242.v0 :=
  witness% EdenMoment.prices 1936 Zone242.valid0 Bundle0242.v0
private theorem check1936 : test 1936 Bundle0242.v0 (EdenMoment.prices 1936) pk1936.result = true := by decide +kernel
theorem ok1936 : Done EdenMoment.prices 1936 := ⟨Bundle0242.v0,pk1936,check1936⟩

private noncomputable def pk1937 : Packet EdenMoment.prices 1937 Bundle0242.v1 :=
  witness% EdenMoment.prices 1937 Zone242.valid1 Bundle0242.v1
private theorem check1937 : test 1937 Bundle0242.v1 (EdenMoment.prices 1937) pk1937.result = true := by decide +kernel
theorem ok1937 : Done EdenMoment.prices 1937 := ⟨Bundle0242.v1,pk1937,check1937⟩

private noncomputable def pk1938 : Packet EdenMoment.prices 1938 Bundle0242.v2 :=
  witness% EdenMoment.prices 1938 Zone242.valid2 Bundle0242.v2
private theorem check1938 : test 1938 Bundle0242.v2 (EdenMoment.prices 1938) pk1938.result = true := by decide +kernel
theorem ok1938 : Done EdenMoment.prices 1938 := ⟨Bundle0242.v2,pk1938,check1938⟩

private noncomputable def pk1939 : Packet EdenMoment.prices 1939 Bundle0242.v3 :=
  witness% EdenMoment.prices 1939 Zone242.valid3 Bundle0242.v3
private theorem check1939 : test 1939 Bundle0242.v3 (EdenMoment.prices 1939) pk1939.result = true := by decide +kernel
theorem ok1939 : Done EdenMoment.prices 1939 := ⟨Bundle0242.v3,pk1939,check1939⟩
theorem ready : Complete prices 1936 1940 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1936) (EdenMoment.single ok1937)) (EdenMoment.merge (EdenMoment.single ok1938) (EdenMoment.single ok1939)))
end TiltSeg0484
#print axioms TiltSeg0484.ready
