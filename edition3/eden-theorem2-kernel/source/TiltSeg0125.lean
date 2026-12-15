import TiltDB
import TiltImport
import Zone0062
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0125

private noncomputable def pk500 : Packet EdenMoment.prices 500 Bundle0062.v4 :=
  witness% EdenMoment.prices 500 Zone62.valid4 Bundle0062.v4
private theorem check500 : test 500 Bundle0062.v4 (EdenMoment.prices 500) pk500.result = true := by decide +kernel
theorem ok500 : Done EdenMoment.prices 500 := ⟨Bundle0062.v4,pk500,check500⟩

private noncomputable def pk501 : Packet EdenMoment.prices 501 Bundle0062.v5 :=
  witness% EdenMoment.prices 501 Zone62.valid5 Bundle0062.v5
private theorem check501 : test 501 Bundle0062.v5 (EdenMoment.prices 501) pk501.result = true := by decide +kernel
theorem ok501 : Done EdenMoment.prices 501 := ⟨Bundle0062.v5,pk501,check501⟩

private noncomputable def pk502 : Packet EdenMoment.prices 502 Bundle0062.v6 :=
  witness% EdenMoment.prices 502 Zone62.valid6 Bundle0062.v6
private theorem check502 : test 502 Bundle0062.v6 (EdenMoment.prices 502) pk502.result = true := by decide +kernel
theorem ok502 : Done EdenMoment.prices 502 := ⟨Bundle0062.v6,pk502,check502⟩

private noncomputable def pk503 : Packet EdenMoment.prices 503 Bundle0062.v7 :=
  witness% EdenMoment.prices 503 Zone62.valid7 Bundle0062.v7
private theorem check503 : test 503 Bundle0062.v7 (EdenMoment.prices 503) pk503.result = true := by decide +kernel
theorem ok503 : Done EdenMoment.prices 503 := ⟨Bundle0062.v7,pk503,check503⟩
theorem ready : Complete prices 500 504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok500) (EdenMoment.single ok501)) (EdenMoment.merge (EdenMoment.single ok502) (EdenMoment.single ok503)))
end TiltSeg0125
#print axioms TiltSeg0125.ready
