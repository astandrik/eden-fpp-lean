import TiltDB
import TiltImport
import Zone0565
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1130

private noncomputable def pk4520 : Packet EdenMoment.prices 4520 Bundle0565.v0 :=
  witness% EdenMoment.prices 4520 Zone565.valid0 Bundle0565.v0
private theorem check4520 : test 4520 Bundle0565.v0 (EdenMoment.prices 4520) pk4520.result = true := by decide +kernel
theorem ok4520 : Done EdenMoment.prices 4520 := ⟨Bundle0565.v0,pk4520,check4520⟩

private noncomputable def pk4521 : Packet EdenMoment.prices 4521 Bundle0565.v1 :=
  witness% EdenMoment.prices 4521 Zone565.valid1 Bundle0565.v1
private theorem check4521 : test 4521 Bundle0565.v1 (EdenMoment.prices 4521) pk4521.result = true := by decide +kernel
theorem ok4521 : Done EdenMoment.prices 4521 := ⟨Bundle0565.v1,pk4521,check4521⟩

private noncomputable def pk4522 : Packet EdenMoment.prices 4522 Bundle0565.v2 :=
  witness% EdenMoment.prices 4522 Zone565.valid2 Bundle0565.v2
private theorem check4522 : test 4522 Bundle0565.v2 (EdenMoment.prices 4522) pk4522.result = true := by decide +kernel
theorem ok4522 : Done EdenMoment.prices 4522 := ⟨Bundle0565.v2,pk4522,check4522⟩

private noncomputable def pk4523 : Packet EdenMoment.prices 4523 Bundle0565.v3 :=
  witness% EdenMoment.prices 4523 Zone565.valid3 Bundle0565.v3
private theorem check4523 : test 4523 Bundle0565.v3 (EdenMoment.prices 4523) pk4523.result = true := by decide +kernel
theorem ok4523 : Done EdenMoment.prices 4523 := ⟨Bundle0565.v3,pk4523,check4523⟩
theorem ready : Complete prices 4520 4524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4520) (EdenMoment.single ok4521)) (EdenMoment.merge (EdenMoment.single ok4522) (EdenMoment.single ok4523)))
end TiltSeg1130
#print axioms TiltSeg1130.ready
