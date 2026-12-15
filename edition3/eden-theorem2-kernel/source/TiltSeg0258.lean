import TiltDB
import TiltImport
import Zone0129
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0258

private noncomputable def pk1032 : Packet EdenMoment.prices 1032 Bundle0129.v0 :=
  witness% EdenMoment.prices 1032 Zone129.valid0 Bundle0129.v0
private theorem check1032 : test 1032 Bundle0129.v0 (EdenMoment.prices 1032) pk1032.result = true := by decide +kernel
theorem ok1032 : Done EdenMoment.prices 1032 := ⟨Bundle0129.v0,pk1032,check1032⟩

private noncomputable def pk1033 : Packet EdenMoment.prices 1033 Bundle0129.v1 :=
  witness% EdenMoment.prices 1033 Zone129.valid1 Bundle0129.v1
private theorem check1033 : test 1033 Bundle0129.v1 (EdenMoment.prices 1033) pk1033.result = true := by decide +kernel
theorem ok1033 : Done EdenMoment.prices 1033 := ⟨Bundle0129.v1,pk1033,check1033⟩

private noncomputable def pk1034 : Packet EdenMoment.prices 1034 Bundle0129.v2 :=
  witness% EdenMoment.prices 1034 Zone129.valid2 Bundle0129.v2
private theorem check1034 : test 1034 Bundle0129.v2 (EdenMoment.prices 1034) pk1034.result = true := by decide +kernel
theorem ok1034 : Done EdenMoment.prices 1034 := ⟨Bundle0129.v2,pk1034,check1034⟩

private noncomputable def pk1035 : Packet EdenMoment.prices 1035 Bundle0129.v3 :=
  witness% EdenMoment.prices 1035 Zone129.valid3 Bundle0129.v3
private theorem check1035 : test 1035 Bundle0129.v3 (EdenMoment.prices 1035) pk1035.result = true := by decide +kernel
theorem ok1035 : Done EdenMoment.prices 1035 := ⟨Bundle0129.v3,pk1035,check1035⟩
theorem ready : Complete prices 1032 1036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1032) (EdenMoment.single ok1033)) (EdenMoment.merge (EdenMoment.single ok1034) (EdenMoment.single ok1035)))
end TiltSeg0258
#print axioms TiltSeg0258.ready
