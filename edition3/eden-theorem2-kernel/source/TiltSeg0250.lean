import TiltDB
import TiltImport
import Zone0125
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0250

private noncomputable def pk1000 : Packet EdenMoment.prices 1000 Bundle0125.v0 :=
  witness% EdenMoment.prices 1000 Zone125.valid0 Bundle0125.v0
private theorem check1000 : test 1000 Bundle0125.v0 (EdenMoment.prices 1000) pk1000.result = true := by decide +kernel
theorem ok1000 : Done EdenMoment.prices 1000 := ⟨Bundle0125.v0,pk1000,check1000⟩

private noncomputable def pk1001 : Packet EdenMoment.prices 1001 Bundle0125.v1 :=
  witness% EdenMoment.prices 1001 Zone125.valid1 Bundle0125.v1
private theorem check1001 : test 1001 Bundle0125.v1 (EdenMoment.prices 1001) pk1001.result = true := by decide +kernel
theorem ok1001 : Done EdenMoment.prices 1001 := ⟨Bundle0125.v1,pk1001,check1001⟩

private noncomputable def pk1002 : Packet EdenMoment.prices 1002 Bundle0125.v2 :=
  witness% EdenMoment.prices 1002 Zone125.valid2 Bundle0125.v2
private theorem check1002 : test 1002 Bundle0125.v2 (EdenMoment.prices 1002) pk1002.result = true := by decide +kernel
theorem ok1002 : Done EdenMoment.prices 1002 := ⟨Bundle0125.v2,pk1002,check1002⟩

private noncomputable def pk1003 : Packet EdenMoment.prices 1003 Bundle0125.v3 :=
  witness% EdenMoment.prices 1003 Zone125.valid3 Bundle0125.v3
private theorem check1003 : test 1003 Bundle0125.v3 (EdenMoment.prices 1003) pk1003.result = true := by decide +kernel
theorem ok1003 : Done EdenMoment.prices 1003 := ⟨Bundle0125.v3,pk1003,check1003⟩
theorem ready : Complete prices 1000 1004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1000) (EdenMoment.single ok1001)) (EdenMoment.merge (EdenMoment.single ok1002) (EdenMoment.single ok1003)))
end TiltSeg0250
#print axioms TiltSeg0250.ready
