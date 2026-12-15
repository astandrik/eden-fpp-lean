import TiltDB
import TiltImport
import Zone0129
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0259

private noncomputable def pk1036 : Packet EdenMoment.prices 1036 Bundle0129.v4 :=
  witness% EdenMoment.prices 1036 Zone129.valid4 Bundle0129.v4
private theorem check1036 : test 1036 Bundle0129.v4 (EdenMoment.prices 1036) pk1036.result = true := by decide +kernel
theorem ok1036 : Done EdenMoment.prices 1036 := ⟨Bundle0129.v4,pk1036,check1036⟩

private noncomputable def pk1037 : Packet EdenMoment.prices 1037 Bundle0129.v5 :=
  witness% EdenMoment.prices 1037 Zone129.valid5 Bundle0129.v5
private theorem check1037 : test 1037 Bundle0129.v5 (EdenMoment.prices 1037) pk1037.result = true := by decide +kernel
theorem ok1037 : Done EdenMoment.prices 1037 := ⟨Bundle0129.v5,pk1037,check1037⟩

private noncomputable def pk1038 : Packet EdenMoment.prices 1038 Bundle0129.v6 :=
  witness% EdenMoment.prices 1038 Zone129.valid6 Bundle0129.v6
private theorem check1038 : test 1038 Bundle0129.v6 (EdenMoment.prices 1038) pk1038.result = true := by decide +kernel
theorem ok1038 : Done EdenMoment.prices 1038 := ⟨Bundle0129.v6,pk1038,check1038⟩

private noncomputable def pk1039 : Packet EdenMoment.prices 1039 Bundle0129.v7 :=
  witness% EdenMoment.prices 1039 Zone129.valid7 Bundle0129.v7
private theorem check1039 : test 1039 Bundle0129.v7 (EdenMoment.prices 1039) pk1039.result = true := by decide +kernel
theorem ok1039 : Done EdenMoment.prices 1039 := ⟨Bundle0129.v7,pk1039,check1039⟩
theorem ready : Complete prices 1036 1040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1036) (EdenMoment.single ok1037)) (EdenMoment.merge (EdenMoment.single ok1038) (EdenMoment.single ok1039)))
end TiltSeg0259
#print axioms TiltSeg0259.ready
