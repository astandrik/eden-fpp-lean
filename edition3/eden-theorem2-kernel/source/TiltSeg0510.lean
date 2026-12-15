import TiltDB
import TiltImport
import Zone0255
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0510

private noncomputable def pk2040 : Packet EdenMoment.prices 2040 Bundle0255.v0 :=
  witness% EdenMoment.prices 2040 Zone255.valid0 Bundle0255.v0
private theorem check2040 : test 2040 Bundle0255.v0 (EdenMoment.prices 2040) pk2040.result = true := by decide +kernel
theorem ok2040 : Done EdenMoment.prices 2040 := ⟨Bundle0255.v0,pk2040,check2040⟩

private noncomputable def pk2041 : Packet EdenMoment.prices 2041 Bundle0255.v1 :=
  witness% EdenMoment.prices 2041 Zone255.valid1 Bundle0255.v1
private theorem check2041 : test 2041 Bundle0255.v1 (EdenMoment.prices 2041) pk2041.result = true := by decide +kernel
theorem ok2041 : Done EdenMoment.prices 2041 := ⟨Bundle0255.v1,pk2041,check2041⟩

private noncomputable def pk2042 : Packet EdenMoment.prices 2042 Bundle0255.v2 :=
  witness% EdenMoment.prices 2042 Zone255.valid2 Bundle0255.v2
private theorem check2042 : test 2042 Bundle0255.v2 (EdenMoment.prices 2042) pk2042.result = true := by decide +kernel
theorem ok2042 : Done EdenMoment.prices 2042 := ⟨Bundle0255.v2,pk2042,check2042⟩

private noncomputable def pk2043 : Packet EdenMoment.prices 2043 Bundle0255.v3 :=
  witness% EdenMoment.prices 2043 Zone255.valid3 Bundle0255.v3
private theorem check2043 : test 2043 Bundle0255.v3 (EdenMoment.prices 2043) pk2043.result = true := by decide +kernel
theorem ok2043 : Done EdenMoment.prices 2043 := ⟨Bundle0255.v3,pk2043,check2043⟩
theorem ready : Complete prices 2040 2044 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2040) (EdenMoment.single ok2041)) (EdenMoment.merge (EdenMoment.single ok2042) (EdenMoment.single ok2043)))
end TiltSeg0510
#print axioms TiltSeg0510.ready
