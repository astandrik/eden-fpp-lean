import TiltDB
import TiltImport
import Zone0245
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0491

private noncomputable def pk1964 : Packet EdenMoment.prices 1964 Bundle0245.v4 :=
  witness% EdenMoment.prices 1964 Zone245.valid4 Bundle0245.v4
private theorem check1964 : test 1964 Bundle0245.v4 (EdenMoment.prices 1964) pk1964.result = true := by decide +kernel
theorem ok1964 : Done EdenMoment.prices 1964 := ⟨Bundle0245.v4,pk1964,check1964⟩

private noncomputable def pk1965 : Packet EdenMoment.prices 1965 Bundle0245.v5 :=
  witness% EdenMoment.prices 1965 Zone245.valid5 Bundle0245.v5
private theorem check1965 : test 1965 Bundle0245.v5 (EdenMoment.prices 1965) pk1965.result = true := by decide +kernel
theorem ok1965 : Done EdenMoment.prices 1965 := ⟨Bundle0245.v5,pk1965,check1965⟩

private noncomputable def pk1966 : Packet EdenMoment.prices 1966 Bundle0245.v6 :=
  witness% EdenMoment.prices 1966 Zone245.valid6 Bundle0245.v6
private theorem check1966 : test 1966 Bundle0245.v6 (EdenMoment.prices 1966) pk1966.result = true := by decide +kernel
theorem ok1966 : Done EdenMoment.prices 1966 := ⟨Bundle0245.v6,pk1966,check1966⟩

private noncomputable def pk1967 : Packet EdenMoment.prices 1967 Bundle0245.v7 :=
  witness% EdenMoment.prices 1967 Zone245.valid7 Bundle0245.v7
private theorem check1967 : test 1967 Bundle0245.v7 (EdenMoment.prices 1967) pk1967.result = true := by decide +kernel
theorem ok1967 : Done EdenMoment.prices 1967 := ⟨Bundle0245.v7,pk1967,check1967⟩
theorem ready : Complete prices 1964 1968 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1964) (EdenMoment.single ok1965)) (EdenMoment.merge (EdenMoment.single ok1966) (EdenMoment.single ok1967)))
end TiltSeg0491
#print axioms TiltSeg0491.ready
