import TiltDB
import TiltImport
import Zone0245
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0490

private noncomputable def pk1960 : Packet EdenMoment.prices 1960 Bundle0245.v0 :=
  witness% EdenMoment.prices 1960 Zone245.valid0 Bundle0245.v0
private theorem check1960 : test 1960 Bundle0245.v0 (EdenMoment.prices 1960) pk1960.result = true := by decide +kernel
theorem ok1960 : Done EdenMoment.prices 1960 := ⟨Bundle0245.v0,pk1960,check1960⟩

private noncomputable def pk1961 : Packet EdenMoment.prices 1961 Bundle0245.v1 :=
  witness% EdenMoment.prices 1961 Zone245.valid1 Bundle0245.v1
private theorem check1961 : test 1961 Bundle0245.v1 (EdenMoment.prices 1961) pk1961.result = true := by decide +kernel
theorem ok1961 : Done EdenMoment.prices 1961 := ⟨Bundle0245.v1,pk1961,check1961⟩

private noncomputable def pk1962 : Packet EdenMoment.prices 1962 Bundle0245.v2 :=
  witness% EdenMoment.prices 1962 Zone245.valid2 Bundle0245.v2
private theorem check1962 : test 1962 Bundle0245.v2 (EdenMoment.prices 1962) pk1962.result = true := by decide +kernel
theorem ok1962 : Done EdenMoment.prices 1962 := ⟨Bundle0245.v2,pk1962,check1962⟩

private noncomputable def pk1963 : Packet EdenMoment.prices 1963 Bundle0245.v3 :=
  witness% EdenMoment.prices 1963 Zone245.valid3 Bundle0245.v3
private theorem check1963 : test 1963 Bundle0245.v3 (EdenMoment.prices 1963) pk1963.result = true := by decide +kernel
theorem ok1963 : Done EdenMoment.prices 1963 := ⟨Bundle0245.v3,pk1963,check1963⟩
theorem ready : Complete prices 1960 1964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1960) (EdenMoment.single ok1961)) (EdenMoment.merge (EdenMoment.single ok1962) (EdenMoment.single ok1963)))
end TiltSeg0490
#print axioms TiltSeg0490.ready
