import TiltDB
import TiltImport
import Zone0119
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0239

private noncomputable def pk956 : Packet EdenMoment.prices 956 Bundle0119.v4 :=
  witness% EdenMoment.prices 956 Zone119.valid4 Bundle0119.v4
private theorem check956 : test 956 Bundle0119.v4 (EdenMoment.prices 956) pk956.result = true := by decide +kernel
theorem ok956 : Done EdenMoment.prices 956 := ⟨Bundle0119.v4,pk956,check956⟩

private noncomputable def pk957 : Packet EdenMoment.prices 957 Bundle0119.v5 :=
  witness% EdenMoment.prices 957 Zone119.valid5 Bundle0119.v5
private theorem check957 : test 957 Bundle0119.v5 (EdenMoment.prices 957) pk957.result = true := by decide +kernel
theorem ok957 : Done EdenMoment.prices 957 := ⟨Bundle0119.v5,pk957,check957⟩

private noncomputable def pk958 : Packet EdenMoment.prices 958 Bundle0119.v6 :=
  witness% EdenMoment.prices 958 Zone119.valid6 Bundle0119.v6
private theorem check958 : test 958 Bundle0119.v6 (EdenMoment.prices 958) pk958.result = true := by decide +kernel
theorem ok958 : Done EdenMoment.prices 958 := ⟨Bundle0119.v6,pk958,check958⟩

private noncomputable def pk959 : Packet EdenMoment.prices 959 Bundle0119.v7 :=
  witness% EdenMoment.prices 959 Zone119.valid7 Bundle0119.v7
private theorem check959 : test 959 Bundle0119.v7 (EdenMoment.prices 959) pk959.result = true := by decide +kernel
theorem ok959 : Done EdenMoment.prices 959 := ⟨Bundle0119.v7,pk959,check959⟩
theorem ready : Complete prices 956 960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok956) (EdenMoment.single ok957)) (EdenMoment.merge (EdenMoment.single ok958) (EdenMoment.single ok959)))
end TiltSeg0239
#print axioms TiltSeg0239.ready
