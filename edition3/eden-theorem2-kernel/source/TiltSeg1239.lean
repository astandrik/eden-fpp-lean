import TiltDB
import TiltImport
import Zone0619
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1239

private noncomputable def pk4956 : Packet EdenMoment.prices 4956 Bundle0619.v4 :=
  witness% EdenMoment.prices 4956 Zone619.valid4 Bundle0619.v4
private theorem check4956 : test 4956 Bundle0619.v4 (EdenMoment.prices 4956) pk4956.result = true := by decide +kernel
theorem ok4956 : Done EdenMoment.prices 4956 := ⟨Bundle0619.v4,pk4956,check4956⟩

private noncomputable def pk4957 : Packet EdenMoment.prices 4957 Bundle0619.v5 :=
  witness% EdenMoment.prices 4957 Zone619.valid5 Bundle0619.v5
private theorem check4957 : test 4957 Bundle0619.v5 (EdenMoment.prices 4957) pk4957.result = true := by decide +kernel
theorem ok4957 : Done EdenMoment.prices 4957 := ⟨Bundle0619.v5,pk4957,check4957⟩

private noncomputable def pk4958 : Packet EdenMoment.prices 4958 Bundle0619.v6 :=
  witness% EdenMoment.prices 4958 Zone619.valid6 Bundle0619.v6
private theorem check4958 : test 4958 Bundle0619.v6 (EdenMoment.prices 4958) pk4958.result = true := by decide +kernel
theorem ok4958 : Done EdenMoment.prices 4958 := ⟨Bundle0619.v6,pk4958,check4958⟩

private noncomputable def pk4959 : Packet EdenMoment.prices 4959 Bundle0619.v7 :=
  witness% EdenMoment.prices 4959 Zone619.valid7 Bundle0619.v7
private theorem check4959 : test 4959 Bundle0619.v7 (EdenMoment.prices 4959) pk4959.result = true := by decide +kernel
theorem ok4959 : Done EdenMoment.prices 4959 := ⟨Bundle0619.v7,pk4959,check4959⟩
theorem ready : Complete prices 4956 4960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4956) (EdenMoment.single ok4957)) (EdenMoment.merge (EdenMoment.single ok4958) (EdenMoment.single ok4959)))
end TiltSeg1239
#print axioms TiltSeg1239.ready
