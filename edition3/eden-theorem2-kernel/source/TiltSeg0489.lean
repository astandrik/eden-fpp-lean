import TiltDB
import TiltImport
import Zone0244
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0489

private noncomputable def pk1956 : Packet EdenMoment.prices 1956 Bundle0244.v4 :=
  witness% EdenMoment.prices 1956 Zone244.valid4 Bundle0244.v4
private theorem check1956 : test 1956 Bundle0244.v4 (EdenMoment.prices 1956) pk1956.result = true := by decide +kernel
theorem ok1956 : Done EdenMoment.prices 1956 := ⟨Bundle0244.v4,pk1956,check1956⟩

private noncomputable def pk1957 : Packet EdenMoment.prices 1957 Bundle0244.v5 :=
  witness% EdenMoment.prices 1957 Zone244.valid5 Bundle0244.v5
private theorem check1957 : test 1957 Bundle0244.v5 (EdenMoment.prices 1957) pk1957.result = true := by decide +kernel
theorem ok1957 : Done EdenMoment.prices 1957 := ⟨Bundle0244.v5,pk1957,check1957⟩

private noncomputable def pk1958 : Packet EdenMoment.prices 1958 Bundle0244.v6 :=
  witness% EdenMoment.prices 1958 Zone244.valid6 Bundle0244.v6
private theorem check1958 : test 1958 Bundle0244.v6 (EdenMoment.prices 1958) pk1958.result = true := by decide +kernel
theorem ok1958 : Done EdenMoment.prices 1958 := ⟨Bundle0244.v6,pk1958,check1958⟩

private noncomputable def pk1959 : Packet EdenMoment.prices 1959 Bundle0244.v7 :=
  witness% EdenMoment.prices 1959 Zone244.valid7 Bundle0244.v7
private theorem check1959 : test 1959 Bundle0244.v7 (EdenMoment.prices 1959) pk1959.result = true := by decide +kernel
theorem ok1959 : Done EdenMoment.prices 1959 := ⟨Bundle0244.v7,pk1959,check1959⟩
theorem ready : Complete prices 1956 1960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1956) (EdenMoment.single ok1957)) (EdenMoment.merge (EdenMoment.single ok1958) (EdenMoment.single ok1959)))
end TiltSeg0489
#print axioms TiltSeg0489.ready
