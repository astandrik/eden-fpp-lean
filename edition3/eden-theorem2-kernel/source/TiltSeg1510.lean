import TiltDB
import TiltImport
import Zone0755
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1510

private noncomputable def pk6040 : Packet EdenMoment.prices 6040 Bundle0755.v0 :=
  witness% EdenMoment.prices 6040 Zone755.valid0 Bundle0755.v0
private theorem check6040 : test 6040 Bundle0755.v0 (EdenMoment.prices 6040) pk6040.result = true := by decide +kernel
theorem ok6040 : Done EdenMoment.prices 6040 := ⟨Bundle0755.v0,pk6040,check6040⟩

private noncomputable def pk6041 : Packet EdenMoment.prices 6041 Bundle0755.v1 :=
  witness% EdenMoment.prices 6041 Zone755.valid1 Bundle0755.v1
private theorem check6041 : test 6041 Bundle0755.v1 (EdenMoment.prices 6041) pk6041.result = true := by decide +kernel
theorem ok6041 : Done EdenMoment.prices 6041 := ⟨Bundle0755.v1,pk6041,check6041⟩

private noncomputable def pk6042 : Packet EdenMoment.prices 6042 Bundle0755.v2 :=
  witness% EdenMoment.prices 6042 Zone755.valid2 Bundle0755.v2
private theorem check6042 : test 6042 Bundle0755.v2 (EdenMoment.prices 6042) pk6042.result = true := by decide +kernel
theorem ok6042 : Done EdenMoment.prices 6042 := ⟨Bundle0755.v2,pk6042,check6042⟩

private noncomputable def pk6043 : Packet EdenMoment.prices 6043 Bundle0755.v3 :=
  witness% EdenMoment.prices 6043 Zone755.valid3 Bundle0755.v3
private theorem check6043 : test 6043 Bundle0755.v3 (EdenMoment.prices 6043) pk6043.result = true := by decide +kernel
theorem ok6043 : Done EdenMoment.prices 6043 := ⟨Bundle0755.v3,pk6043,check6043⟩
theorem ready : Complete prices 6040 6044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6040) (EdenMoment.single ok6041)) (EdenMoment.merge (EdenMoment.single ok6042) (EdenMoment.single ok6043)))
end TiltSeg1510
#print axioms TiltSeg1510.ready
