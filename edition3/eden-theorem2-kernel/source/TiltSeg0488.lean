import TiltDB
import TiltImport
import Zone0244
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0488

private noncomputable def pk1952 : Packet EdenMoment.prices 1952 Bundle0244.v0 :=
  witness% EdenMoment.prices 1952 Zone244.valid0 Bundle0244.v0
private theorem check1952 : test 1952 Bundle0244.v0 (EdenMoment.prices 1952) pk1952.result = true := by decide +kernel
theorem ok1952 : Done EdenMoment.prices 1952 := ⟨Bundle0244.v0,pk1952,check1952⟩

private noncomputable def pk1953 : Packet EdenMoment.prices 1953 Bundle0244.v1 :=
  witness% EdenMoment.prices 1953 Zone244.valid1 Bundle0244.v1
private theorem check1953 : test 1953 Bundle0244.v1 (EdenMoment.prices 1953) pk1953.result = true := by decide +kernel
theorem ok1953 : Done EdenMoment.prices 1953 := ⟨Bundle0244.v1,pk1953,check1953⟩

private noncomputable def pk1954 : Packet EdenMoment.prices 1954 Bundle0244.v2 :=
  witness% EdenMoment.prices 1954 Zone244.valid2 Bundle0244.v2
private theorem check1954 : test 1954 Bundle0244.v2 (EdenMoment.prices 1954) pk1954.result = true := by decide +kernel
theorem ok1954 : Done EdenMoment.prices 1954 := ⟨Bundle0244.v2,pk1954,check1954⟩

private noncomputable def pk1955 : Packet EdenMoment.prices 1955 Bundle0244.v3 :=
  witness% EdenMoment.prices 1955 Zone244.valid3 Bundle0244.v3
private theorem check1955 : test 1955 Bundle0244.v3 (EdenMoment.prices 1955) pk1955.result = true := by decide +kernel
theorem ok1955 : Done EdenMoment.prices 1955 := ⟨Bundle0244.v3,pk1955,check1955⟩
theorem ready : Complete prices 1952 1956 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1952) (EdenMoment.single ok1953)) (EdenMoment.merge (EdenMoment.single ok1954) (EdenMoment.single ok1955)))
end TiltSeg0488
#print axioms TiltSeg0488.ready
