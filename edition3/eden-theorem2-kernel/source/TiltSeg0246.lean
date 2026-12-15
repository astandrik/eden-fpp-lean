import TiltDB
import TiltImport
import Zone0123
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0246

private noncomputable def pk984 : Packet EdenMoment.prices 984 Bundle0123.v0 :=
  witness% EdenMoment.prices 984 Zone123.valid0 Bundle0123.v0
private theorem check984 : test 984 Bundle0123.v0 (EdenMoment.prices 984) pk984.result = true := by decide +kernel
theorem ok984 : Done EdenMoment.prices 984 := ⟨Bundle0123.v0,pk984,check984⟩

private noncomputable def pk985 : Packet EdenMoment.prices 985 Bundle0123.v1 :=
  witness% EdenMoment.prices 985 Zone123.valid1 Bundle0123.v1
private theorem check985 : test 985 Bundle0123.v1 (EdenMoment.prices 985) pk985.result = true := by decide +kernel
theorem ok985 : Done EdenMoment.prices 985 := ⟨Bundle0123.v1,pk985,check985⟩

private noncomputable def pk986 : Packet EdenMoment.prices 986 Bundle0123.v2 :=
  witness% EdenMoment.prices 986 Zone123.valid2 Bundle0123.v2
private theorem check986 : test 986 Bundle0123.v2 (EdenMoment.prices 986) pk986.result = true := by decide +kernel
theorem ok986 : Done EdenMoment.prices 986 := ⟨Bundle0123.v2,pk986,check986⟩

private noncomputable def pk987 : Packet EdenMoment.prices 987 Bundle0123.v3 :=
  witness% EdenMoment.prices 987 Zone123.valid3 Bundle0123.v3
private theorem check987 : test 987 Bundle0123.v3 (EdenMoment.prices 987) pk987.result = true := by decide +kernel
theorem ok987 : Done EdenMoment.prices 987 := ⟨Bundle0123.v3,pk987,check987⟩
theorem ready : Complete prices 984 988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok984) (EdenMoment.single ok985)) (EdenMoment.merge (EdenMoment.single ok986) (EdenMoment.single ok987)))
end TiltSeg0246
#print axioms TiltSeg0246.ready
