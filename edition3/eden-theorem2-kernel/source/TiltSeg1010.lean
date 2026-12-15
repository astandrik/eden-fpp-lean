import TiltDB
import TiltImport
import Zone0505
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1010

private noncomputable def pk4040 : Packet EdenMoment.prices 4040 Bundle0505.v0 :=
  witness% EdenMoment.prices 4040 Zone505.valid0 Bundle0505.v0
private theorem check4040 : test 4040 Bundle0505.v0 (EdenMoment.prices 4040) pk4040.result = true := by decide +kernel
theorem ok4040 : Done EdenMoment.prices 4040 := ⟨Bundle0505.v0,pk4040,check4040⟩

private noncomputable def pk4041 : Packet EdenMoment.prices 4041 Bundle0505.v1 :=
  witness% EdenMoment.prices 4041 Zone505.valid1 Bundle0505.v1
private theorem check4041 : test 4041 Bundle0505.v1 (EdenMoment.prices 4041) pk4041.result = true := by decide +kernel
theorem ok4041 : Done EdenMoment.prices 4041 := ⟨Bundle0505.v1,pk4041,check4041⟩

private noncomputable def pk4042 : Packet EdenMoment.prices 4042 Bundle0505.v2 :=
  witness% EdenMoment.prices 4042 Zone505.valid2 Bundle0505.v2
private theorem check4042 : test 4042 Bundle0505.v2 (EdenMoment.prices 4042) pk4042.result = true := by decide +kernel
theorem ok4042 : Done EdenMoment.prices 4042 := ⟨Bundle0505.v2,pk4042,check4042⟩

private noncomputable def pk4043 : Packet EdenMoment.prices 4043 Bundle0505.v3 :=
  witness% EdenMoment.prices 4043 Zone505.valid3 Bundle0505.v3
private theorem check4043 : test 4043 Bundle0505.v3 (EdenMoment.prices 4043) pk4043.result = true := by decide +kernel
theorem ok4043 : Done EdenMoment.prices 4043 := ⟨Bundle0505.v3,pk4043,check4043⟩
theorem ready : Complete prices 4040 4044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4040) (EdenMoment.single ok4041)) (EdenMoment.merge (EdenMoment.single ok4042) (EdenMoment.single ok4043)))
end TiltSeg1010
#print axioms TiltSeg1010.ready
