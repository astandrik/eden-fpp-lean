import TiltDB
import TiltImport
import Zone0125
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0251

private noncomputable def pk1004 : Packet EdenMoment.prices 1004 Bundle0125.v4 :=
  witness% EdenMoment.prices 1004 Zone125.valid4 Bundle0125.v4
private theorem check1004 : test 1004 Bundle0125.v4 (EdenMoment.prices 1004) pk1004.result = true := by decide +kernel
theorem ok1004 : Done EdenMoment.prices 1004 := ⟨Bundle0125.v4,pk1004,check1004⟩

private noncomputable def pk1005 : Packet EdenMoment.prices 1005 Bundle0125.v5 :=
  witness% EdenMoment.prices 1005 Zone125.valid5 Bundle0125.v5
private theorem check1005 : test 1005 Bundle0125.v5 (EdenMoment.prices 1005) pk1005.result = true := by decide +kernel
theorem ok1005 : Done EdenMoment.prices 1005 := ⟨Bundle0125.v5,pk1005,check1005⟩

private noncomputable def pk1006 : Packet EdenMoment.prices 1006 Bundle0125.v6 :=
  witness% EdenMoment.prices 1006 Zone125.valid6 Bundle0125.v6
private theorem check1006 : test 1006 Bundle0125.v6 (EdenMoment.prices 1006) pk1006.result = true := by decide +kernel
theorem ok1006 : Done EdenMoment.prices 1006 := ⟨Bundle0125.v6,pk1006,check1006⟩

private noncomputable def pk1007 : Packet EdenMoment.prices 1007 Bundle0125.v7 :=
  witness% EdenMoment.prices 1007 Zone125.valid7 Bundle0125.v7
private theorem check1007 : test 1007 Bundle0125.v7 (EdenMoment.prices 1007) pk1007.result = true := by decide +kernel
theorem ok1007 : Done EdenMoment.prices 1007 := ⟨Bundle0125.v7,pk1007,check1007⟩
theorem ready : Complete prices 1004 1008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1004) (EdenMoment.single ok1005)) (EdenMoment.merge (EdenMoment.single ok1006) (EdenMoment.single ok1007)))
end TiltSeg0251
#print axioms TiltSeg0251.ready
