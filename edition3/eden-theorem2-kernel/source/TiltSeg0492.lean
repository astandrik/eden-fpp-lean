import TiltDB
import TiltImport
import Zone0246
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0492

private noncomputable def pk1968 : Packet EdenMoment.prices 1968 Bundle0246.v0 :=
  witness% EdenMoment.prices 1968 Zone246.valid0 Bundle0246.v0
private theorem check1968 : test 1968 Bundle0246.v0 (EdenMoment.prices 1968) pk1968.result = true := by decide +kernel
theorem ok1968 : Done EdenMoment.prices 1968 := ⟨Bundle0246.v0,pk1968,check1968⟩

private noncomputable def pk1969 : Packet EdenMoment.prices 1969 Bundle0246.v1 :=
  witness% EdenMoment.prices 1969 Zone246.valid1 Bundle0246.v1
private theorem check1969 : test 1969 Bundle0246.v1 (EdenMoment.prices 1969) pk1969.result = true := by decide +kernel
theorem ok1969 : Done EdenMoment.prices 1969 := ⟨Bundle0246.v1,pk1969,check1969⟩

private noncomputable def pk1970 : Packet EdenMoment.prices 1970 Bundle0246.v2 :=
  witness% EdenMoment.prices 1970 Zone246.valid2 Bundle0246.v2
private theorem check1970 : test 1970 Bundle0246.v2 (EdenMoment.prices 1970) pk1970.result = true := by decide +kernel
theorem ok1970 : Done EdenMoment.prices 1970 := ⟨Bundle0246.v2,pk1970,check1970⟩

private noncomputable def pk1971 : Packet EdenMoment.prices 1971 Bundle0246.v3 :=
  witness% EdenMoment.prices 1971 Zone246.valid3 Bundle0246.v3
private theorem check1971 : test 1971 Bundle0246.v3 (EdenMoment.prices 1971) pk1971.result = true := by decide +kernel
theorem ok1971 : Done EdenMoment.prices 1971 := ⟨Bundle0246.v3,pk1971,check1971⟩
theorem ready : Complete prices 1968 1972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1968) (EdenMoment.single ok1969)) (EdenMoment.merge (EdenMoment.single ok1970) (EdenMoment.single ok1971)))
end TiltSeg0492
#print axioms TiltSeg0492.ready
