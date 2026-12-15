import TiltDB
import TiltImport
import Zone0242
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0485

private noncomputable def pk1940 : Packet EdenMoment.prices 1940 Bundle0242.v4 :=
  witness% EdenMoment.prices 1940 Zone242.valid4 Bundle0242.v4
private theorem check1940 : test 1940 Bundle0242.v4 (EdenMoment.prices 1940) pk1940.result = true := by decide +kernel
theorem ok1940 : Done EdenMoment.prices 1940 := ⟨Bundle0242.v4,pk1940,check1940⟩

private noncomputable def pk1941 : Packet EdenMoment.prices 1941 Bundle0242.v5 :=
  witness% EdenMoment.prices 1941 Zone242.valid5 Bundle0242.v5
private theorem check1941 : test 1941 Bundle0242.v5 (EdenMoment.prices 1941) pk1941.result = true := by decide +kernel
theorem ok1941 : Done EdenMoment.prices 1941 := ⟨Bundle0242.v5,pk1941,check1941⟩

private noncomputable def pk1942 : Packet EdenMoment.prices 1942 Bundle0242.v6 :=
  witness% EdenMoment.prices 1942 Zone242.valid6 Bundle0242.v6
private theorem check1942 : test 1942 Bundle0242.v6 (EdenMoment.prices 1942) pk1942.result = true := by decide +kernel
theorem ok1942 : Done EdenMoment.prices 1942 := ⟨Bundle0242.v6,pk1942,check1942⟩

private noncomputable def pk1943 : Packet EdenMoment.prices 1943 Bundle0242.v7 :=
  witness% EdenMoment.prices 1943 Zone242.valid7 Bundle0242.v7
private theorem check1943 : test 1943 Bundle0242.v7 (EdenMoment.prices 1943) pk1943.result = true := by decide +kernel
theorem ok1943 : Done EdenMoment.prices 1943 := ⟨Bundle0242.v7,pk1943,check1943⟩
theorem ready : Complete prices 1940 1944 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1940) (EdenMoment.single ok1941)) (EdenMoment.merge (EdenMoment.single ok1942) (EdenMoment.single ok1943)))
end TiltSeg0485
#print axioms TiltSeg0485.ready
