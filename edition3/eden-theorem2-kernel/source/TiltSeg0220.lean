import TiltDB
import TiltImport
import Zone0110
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0220

private noncomputable def pk880 : Packet EdenMoment.prices 880 Bundle0110.v0 :=
  witness% EdenMoment.prices 880 Zone110.valid0 Bundle0110.v0
private theorem check880 : test 880 Bundle0110.v0 (EdenMoment.prices 880) pk880.result = true := by decide +kernel
theorem ok880 : Done EdenMoment.prices 880 := ⟨Bundle0110.v0,pk880,check880⟩

private noncomputable def pk881 : Packet EdenMoment.prices 881 Bundle0110.v1 :=
  witness% EdenMoment.prices 881 Zone110.valid1 Bundle0110.v1
private theorem check881 : test 881 Bundle0110.v1 (EdenMoment.prices 881) pk881.result = true := by decide +kernel
theorem ok881 : Done EdenMoment.prices 881 := ⟨Bundle0110.v1,pk881,check881⟩

private noncomputable def pk882 : Packet EdenMoment.prices 882 Bundle0110.v2 :=
  witness% EdenMoment.prices 882 Zone110.valid2 Bundle0110.v2
private theorem check882 : test 882 Bundle0110.v2 (EdenMoment.prices 882) pk882.result = true := by decide +kernel
theorem ok882 : Done EdenMoment.prices 882 := ⟨Bundle0110.v2,pk882,check882⟩

private noncomputable def pk883 : Packet EdenMoment.prices 883 Bundle0110.v3 :=
  witness% EdenMoment.prices 883 Zone110.valid3 Bundle0110.v3
private theorem check883 : test 883 Bundle0110.v3 (EdenMoment.prices 883) pk883.result = true := by decide +kernel
theorem ok883 : Done EdenMoment.prices 883 := ⟨Bundle0110.v3,pk883,check883⟩
theorem ready : Complete prices 880 884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok880) (EdenMoment.single ok881)) (EdenMoment.merge (EdenMoment.single ok882) (EdenMoment.single ok883)))
end TiltSeg0220
#print axioms TiltSeg0220.ready
